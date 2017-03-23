script "levureGenerateAPIDocs"
# To generate API docs open this stack in the LiveCode IDE and run the following script:
# dispatch "generateAPIDocs" to stack "levuregenerateapidocs"
command generateAPIDocs
  local tRootFolder, tDocFolder, tFilename, tScript, tAPIData, tLibraryA
  local tElementsA, tEntriesA, tCounter

  set the itemdelimiter to "/"
  put the effective filename of this stack into tRootFolder
  put item 1 to -2 of tRootFolder into tDocFolder
  put "levure" into item -2 to -1 of tRootFolder
  if there is not a folder tRootFolder then
    answer error "Could not find the `levure` repository:" && tRootFolder
    exit to top
  end if

  put tRootFolder & "/framework/levure.livecodescript" into tFilename
  put textDecode(url ("binfile:" & tFilename), "utf8") into tScript

  dispatch "revDocsExtractDocBlocks" to stack "revDocsParser" with tScript, tFilename, tAPIData, tLibraryA

  local tHandlers, tHandler
  local tHandlerLinks, tContent, i
  local tSummary, tReturns, tDescription, tExample, tParameters

  put the keys of tAPIData into tHandlers
  sort lines of tHandlers by each

  repeat for each line tHandler in tHandlers
    add 1 to tCounter

    if tCounter > 1 then put "<br>" & cr & cr after tContent

    put empty into tSummary
    put empty into tReturns
    put empty into tDescription
    put empty into tExample
    put empty into tParameters

    dispatch function "revDocsExtractElements" to stack "revDocsParser" with tAPIData[tHandler]["comments"]
    put the result into tElementsA
    dispatch function "revDocsGroupElements" to stack "revDocsParser" with tElementsA
    put the result into tEntriesA

    if tCounter > 1 and tCounter mod 5 is 1 then
      put ">" & cr after tHandlerLinks
    end if
    put "- [" & tHandler & "](#" & tHandler & ")" & cr after tHandlerLinks

    put "##" && "<a name=" & quote & tHandler & quote & "></a>" & tHandler & cr & cr after tContent
    put "**Type**:" && tAPIData[tHandler]["type"] & cr & cr after tContent
    put "**Syntax**:" && "`" & tAPIData[tHandler]["syntax"][1] & "`" & cr & cr after tContent

    repeat with i = 1 to the number of elements of tElementsA
      switch tElementsA[i]["name"]
      case "Summary"
        put "**" & tElementsA[i]["name"] & "**:" && tElementsA[i]["content"] into tSummary
        break

      case "Returns"
        put "**" & tElementsA[i]["name"] & "**:" && word 1 to -1 of tElementsA[i]["content"] into tReturns
        break

      case "it"
      case "the result"
        if tReturns is not empty then put "<br>" after tReturns
        put "**" & tElementsA[i]["name"] & "**:" && word 1 to -1 of tElementsA[i]["content"] after tReturns
        break

      case "Description"
        put "**" & tElementsA[i]["name"] & "**:" & cr & cr & tElementsA[i]["content"] into tDescription
        break

      case "Example"
        put "**" & tElementsA[i]["name"] & "**:" & cr & "```" & cr & tElementsA[i]["content"] & cr & "```" into tExample
        break

      default
        if tElementsA[i]["name"] is among the keys of tAPIData[tHandler]["params"] then
          put "| `" & tElementsA[i]["name"] & "` | " && tElementsA[i]["content"] && "|" & cr after tParameters
        end if
      end switch
    end repeat

    if tParameters is not empty then
      delete the last char of tParameters

      put "**Parameters**:" & cr & cr & \
            "| Name | Description |" & cr & \
            "|:---- |:----------- |" & cr before tParameters
    end if

    put tSummary & cr & cr after tContent
    if tReturns is not empty then put tReturns & cr & cr after tContent
    if tParameters is not empty then put tParameters & cr & cr after tContent
    if tDescription is not empty then put tDescription & cr & cr after tContent
    if tExample is not empty then put tExample & cr & cr after tContent
  end repeat

  delete the last char of tHandlerLinks
  if the last char of tHandlerLinks is ">" then delete the last char of tHandlerLinks

  put textEncode(tHandlerLinks & cr & cr & "<br>" & cr & cr & tContent, "utf8") into URL("binfile:" & tDocFolder & "/Levure-API.md")
end generateAPIDocs


private function _esc pStr
  local tChar

  replace "<" with "&lt;" in pStr

  repeat for each char tChar in "\`*_{}[]()#+-.!"
    replace tChar with "\" & tChar in pStr
  end repeat

  return pStr
end _esc
