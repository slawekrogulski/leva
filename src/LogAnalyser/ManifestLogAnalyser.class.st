"
Please describe the package using the class comment of the included manifest class. The manifest class also includes other additional metadata for the package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser
"
Class {
	#name : 'ManifestLogAnalyser',
	#superclass : 'PackageManifest',
	#category : 'LogAnalyser-Manifest',
	#package : 'LogAnalyser',
	#tag : 'Manifest'
}

{ #category : 'code-critics' }
ManifestLogAnalyser class >> ruleBadMessageRule2V1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGMethodDefinition #(#LogEntryFormPresenter #rebuildForm #false)) #'2026-12-16T00:20:53.234913+11:00') )
]

{ #category : 'code-critics' }
ManifestLogAnalyser class >> ruleReCyclomaticComplexityRuleV1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGMethodDefinition #(#LogEntryTablePresenter #buildTree #false)) #'2026-12-28T16:28:21.397972+08:00') )
]

{ #category : 'code-critics' }
ManifestLogAnalyser class >> ruleTempsReadBeforeWrittenRuleV1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGMethodDefinition #(#LogEntryTablePresenter #buildTree #false)) #'2026-12-23T21:32:06.008485+11:00') )
]
