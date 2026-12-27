"
FieldPresenter
"
Class {
	#name : 'FieldPresenter',
	#superclass : 'SpPresenterWithModel',
	#instVars : [
		'labelWidth'
	],
	#category : 'LogAnalyser',
	#package : 'LogAnalyser'
}

{ #category : 'evaluating' }
FieldPresenter >> fieldValue [
  self subclassResponsibility 
]

{ #category : 'initialization' }
FieldPresenter >> initialize [ 
  super initialize.
  labelWidth := 100.
]

{ #category : 'initialization' }
FieldPresenter >> initializePresenters [ 
  |_layout|

  _layout := SpBoxLayout newLeftToRight.
  _layout add: self label.
  _layout add: self fieldValue.

  self layout: _layout .
  
]

{ #category : 'accessing' }
FieldPresenter >> label [
  |l|
  l := self newLabel.
  ^self newLabel
    label: self labelName;
    width: labelWidth;
    yourself.
]

{ #category : 'as yet unclassified' }
FieldPresenter >> labelName [
  self subclassResponsibility .
]
