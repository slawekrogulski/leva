"
ClassNamePresenter
"
Class {
	#name : 'ClassNamePresenter',
	#superclass : 'FieldPresenter',
	#category : 'LogAnalyser',
	#package : 'LogAnalyser'
}

{ #category : 'as yet unclassified' }
ClassNamePresenter >> fieldValue [
	^ self model class name
]

{ #category : 'as yet unclassified' }
ClassNamePresenter >> labelName [
	^'class'
]
