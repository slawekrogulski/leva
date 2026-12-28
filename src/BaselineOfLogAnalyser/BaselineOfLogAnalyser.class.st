Class {
	#name : 'BaselineOfLogAnalyser',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfLogAnalyser',
	#package : 'BaselineOfLogAnalyser'
}

{ #category : 'baselines' }
BaselineOfLogAnalyser >> baseline: spec [
  <baseline>
  spec for: #common do: [
    "External dependencies"
    spec
      baseline: 'NeoJSON'
      with: [ spec repository: 'github://svenvc/NeoJSON/repository' ].

    "Packages"
    spec
      package: 'LogAnalyser' with: [ spec requires: #('NeoJSON') ] ]
]
