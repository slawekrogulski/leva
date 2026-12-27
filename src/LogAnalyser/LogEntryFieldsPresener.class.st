"
LogEntryFieldsPresener
"
Class {
	#name : 'LogEntryFieldsPresener',
	#superclass : 'SpPresenterWithModel',
	#instVars : [
		'fields'
	],
	#category : 'LogAnalyser',
	#package : 'LogAnalyser'
}

{ #category : 'initialization' }
LogEntryFieldsPresener >> initialize [ 
  super initialize.
  fields := OrderedCollection new.
]

{ #category : 'initialization' }
LogEntryFieldsPresener >> initializeFields [
  fields := SpBoxLayout newTopToBottom .
  fields add: (self instantiate: (ClassNamePresenter on: (self model))).
]

{ #category : 'initialization' }
LogEntryFieldsPresener >> initializePresenters [
  self layout: fields
]
