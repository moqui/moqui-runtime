<!DOCTYPE HTML>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <#if html_keywords?has_content><meta name="keywords" content="${html_keywords?html}"></#if>
    <#if html_description?has_content><meta name="description" content="${html_description?html}"></#if>
    <#assign parentMenuName = (sri.screenUrlInfo.parentScreen.getDefaultMenuName())!"">
    <#assign defaultMenuName = sri.screenUrlInfo.targetScreen.getDefaultMenuName()>
    <title><#if html_title?has_content>${html_title?html}<#else><#if parentMenuName?has_content>${ec.resource.expand(parentMenuName, "")} - </#if><#if defaultMenuName?has_content>${ec.resource.expand(defaultMenuName, "")}</#if></#if></title>
    <link rel="apple-touch-icon" href="/MoquiLogo100.png"/>
<#-- Style Sheets -->
<#assign seenStyleSheets = []>
<#list sri.getThemeValues("STRT_STYLESHEET") as styleSheetLocation>
  <#if !seenStyleSheets?seq_contains(styleSheetLocation)>
    <#assign seenStyleSheets = seenStyleSheets + [styleSheetLocation]>
    <#assign hrefUrl = sri.buildUrl(styleSheetLocation).url>
    <link href="${hrefUrl}<#if !styleSheetLocation?starts_with("http") && !hrefUrl?contains("?")>?v=${ec.web.getResourceDistinctValue()}</#if>" rel="stylesheet" type="text/css">
  </#if>
</#list>
<#list html_stylesheets?if_exists as styleSheetLocation>
  <#if !seenStyleSheets?seq_contains(styleSheetLocation)>
    <#assign seenStyleSheets = seenStyleSheets + [styleSheetLocation]>
    <#assign hrefUrl = sri.buildUrl(styleSheetLocation).url>
    <link href="${hrefUrl}<#if !styleSheetLocation?starts_with("http") && !hrefUrl?contains("?")>?v=${ec.web.getResourceDistinctValue()}</#if>" rel="stylesheet" type="text/css">
  </#if>
</#list>
<#-- JavaScript -->
<#assign seenScripts = []>
<#list html_scripts?if_exists as scriptLocation>
  <#if !seenScripts?seq_contains(scriptLocation)>
    <#assign seenScripts = seenScripts + [scriptLocation]>
    <#assign srcUrl = sri.buildUrl(scriptLocation).url>
    <script src="${srcUrl}<#if !scriptLocation?starts_with("http") && !srcUrl?contains("?")>?v=${ec.web.getResourceDistinctValue()}</#if>" type="text/javascript"></script>
  </#if>
</#list>
<#list sri.getThemeValues("STRT_SCRIPT") as scriptLocation>
  <#if !seenScripts?seq_contains(scriptLocation)>
    <#assign seenScripts = seenScripts + [scriptLocation]>
    <#assign srcUrl = sri.buildUrl(scriptLocation).url>
    <script src="${srcUrl}<#if !scriptLocation?starts_with("http") && !srcUrl?contains("?")>?v=${ec.web.getResourceDistinctValue()}</#if>" type="text/javascript"></script>
  </#if>
</#list>
<#-- Icon -->
<#list sri.getThemeValues("STRT_SHORTCUT_ICON") as iconLocation>
    <link rel="shortcut icon" href="${sri.buildUrl(iconLocation).url}">
</#list>
</head>
<#assign bodyClassList = sri.getThemeValues("STRT_BODY_CLASS")>
<#assign instancePurpose = Static["java.lang.System"].getProperty("instance_purpose")!"production">
<body class="${instancePurpose?html}<#list bodyClassList as bodyClass> ${bodyClass}</#list> ${(sri.screenUrlInfo.targetScreen.screenName)!""}<#if hideNav! == "true"> hide-nav</#if>">
