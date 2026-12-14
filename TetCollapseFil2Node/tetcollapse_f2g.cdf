(* Content-type: application/vnd.wolfram.cdf.text *)

(*** Wolfram CDF File ***)
(* http://www.wolfram.com/cdf *)

(* CreatedBy='Mathematica 10.2' *)

(*************************************************************************)
(*                                                                       *)
(*  The Mathematica License under which this file was created prohibits  *)
(*  restricting third parties in receipt of this file from republishing  *)
(*  or redistributing it by any means, including but not limited to      *)
(*  rights management or terms of use, without the express consent of    *)
(*  Wolfram Research, Inc. For additional information concerning CDF     *)
(*  licensing and redistribution see:                                    *)
(*                                                                       *)
(*        www.wolfram.com/cdf/adopting-cdf/licensing-options.html        *)
(*                                                                       *)
(*************************************************************************)

(*CacheID: 234*)
(* Internal cache information:
NotebookFileLineBreakTest
NotebookFileLineBreakTest
NotebookDataPosition[      1064,         20]
NotebookDataLength[     87902,       2141]
NotebookOptionsPosition[     86458,       2078]
NotebookOutlinePosition[     87001,       2102]
CellTagsIndexPosition[     86958,       2099]
WindowFrame->Normal*)

(* Beginning of Notebook Content *)
Notebook[{

Cell[CellGroupData[{
Cell[BoxData[
 RowBox[{
  RowBox[{"pp", "[", 
   RowBox[{"a_", ",", "f_"}], "]"}], ":=", 
  RowBox[{"a", "-", 
   RowBox[{"f", 
    RowBox[{"(", 
     RowBox[{"f", ".", "a"}], ")"}]}]}]}]], "Input", "PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{
  RowBox[{"ndot", "[", 
   RowBox[{"x_", ",", "y_"}], "]"}], ":=", 
  RowBox[{
   RowBox[{"x", ".", "y"}], "/", 
   RowBox[{"(", 
    RowBox[{
     RowBox[{"Norm", "[", "x", "]"}], 
     RowBox[{"Norm", "[", "y", "]"}]}], ")"}]}]}]], "Input", \
"PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{
  RowBox[{"ppd", "[", 
   RowBox[{"a_", ",", "b_", ",", "f_"}], "]"}], ":=", 
  RowBox[{"ndot", "[", 
   RowBox[{
    RowBox[{"pp", "[", 
     RowBox[{"a", ",", "f"}], "]"}], ",", 
    RowBox[{"pp", "[", 
     RowBox[{"b", ",", "f"}], "]"}]}], "]"}]}]], "Input", \
"PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[{
 RowBox[{
  RowBox[{"Phi", "[", 
   RowBox[{"f1_", ",", "f2_"}], "]"}], ":=", 
  RowBox[{"ArcCos", "[", 
   RowBox[{
    RowBox[{"f1", ".", "f2"}], "/", 
    RowBox[{"(", 
     RowBox[{
      RowBox[{"Norm", "[", "f1", "]"}], 
      RowBox[{"Norm", "[", "f2", "]"}]}], ")"}]}], 
   "]"}]}], "\[IndentingNewLine]", 
 RowBox[{
  RowBox[{"PhiP", "[", 
   RowBox[{"f1_", ",", "f2_", ",", "p_"}], "]"}], ":=", 
  RowBox[{"Phi", "[", 
   RowBox[{
    RowBox[{"pp", "[", 
     RowBox[{"f1", ",", "p"}], "]"}], ",", 
    RowBox[{"pp", "[", 
     RowBox[{"f2", ",", "p"}], "]"}]}], "]"}]}]}], "Input", \
"PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{
  RowBox[{"SecondProj", "[", 
   RowBox[{
   "s34p1_", ",", "a1_", ",", "f1_", ",", "f2_", ",", "f3_", ",", "f4_"}], 
   "]"}], ":=", 
  RowBox[{"s34p1", " ", 
   RowBox[{
    RowBox[{"Sin", "[", 
     RowBox[{"PhiP", "[", 
      RowBox[{"f2", ",", "f4", ",", "f1"}], "]"}], "]"}], "/", 
    RowBox[{"Sin", "[", 
     RowBox[{
      RowBox[{"2", "\[Pi]"}], "-", 
      RowBox[{"PhiP", "[", 
       RowBox[{"f2", ",", "f4", ",", "f1"}], "]"}], "-", 
      RowBox[{"PhiP", "[", 
       RowBox[{"f2", ",", "f3", ",", "f1"}], "]"}]}], "]"}]}], 
   RowBox[{"{", 
    RowBox[{
     RowBox[{"Cos", "[", 
      RowBox[{
       RowBox[{"-", 
        RowBox[{"PhiP", "[", 
         RowBox[{"f2", ",", "f3", ",", "f1"}], "]"}]}], "-", "\[Pi]", "+", 
       "a1"}], "]"}], ",", 
     RowBox[{"Sin", "[", 
      RowBox[{
       RowBox[{"-", 
        RowBox[{"PhiP", "[", 
         RowBox[{"f2", ",", "f3", ",", "f1"}], "]"}]}], "-", "\[Pi]", "+", 
       "a1"}], "]"}]}], "}"}]}]}]], "Input", "PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[{
 RowBox[{
  RowBox[{"f1f", "=", 
   RowBox[{"{", 
    RowBox[{"0", ",", "0", ",", "1"}], "}"}]}], 
  ";"}], "\[IndentingNewLine]", 
 RowBox[{
  RowBox[{"f2f", "=", 
   RowBox[{"{", 
    RowBox[{
     RowBox[{"1", "/", 
      RowBox[{"Sqrt", "[", "3", "]"}]}], ",", "0", ",", 
     RowBox[{"-", 
      RowBox[{"Sqrt", "[", 
       RowBox[{"1", "/", "24"}], "]"}]}]}], "}"}]}], 
  ";"}], "\[IndentingNewLine]", 
 RowBox[{
  RowBox[{"f3f", "=", 
   RowBox[{"{", 
    RowBox[{
     RowBox[{
      RowBox[{"-", "1"}], "/", 
      RowBox[{"(", 
       RowBox[{"2", 
        RowBox[{"Sqrt", "[", "3", "]"}]}], ")"}]}], ",", 
     RowBox[{
      RowBox[{"-", "1"}], "/", "2"}], ",", 
     RowBox[{"-", 
      RowBox[{"Sqrt", "[", 
       RowBox[{"1", "/", "24"}], "]"}]}]}], "}"}]}], 
  ";"}], "\[IndentingNewLine]", 
 RowBox[{
  RowBox[{"f4f", "=", 
   RowBox[{"{", 
    RowBox[{
     RowBox[{
      RowBox[{"-", "1"}], "/", 
      RowBox[{"(", 
       RowBox[{"2", 
        RowBox[{"Sqrt", "[", "3", "]"}]}], ")"}]}], ",", 
     RowBox[{"1", "/", "2"}], ",", 
     RowBox[{"-", 
      RowBox[{"Sqrt", "[", 
       RowBox[{"1", "/", "24"}], "]"}]}]}], "}"}]}], ";"}]}], "Input", \
"PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{
  RowBox[{"sr", "[", 
   RowBox[{"a_", ",", "b_", ",", "c_"}], "]"}], ":=", 
  RowBox[{"If", "[", 
   RowBox[{
    RowBox[{
     RowBox[{
      RowBox[{
       RowBox[{"Norm", "[", "a", "]"}], 
       RowBox[{"Norm", "[", "b", "]"}], 
       RowBox[{"Norm", "[", "c", "]"}]}], "+", 
      RowBox[{
       RowBox[{"(", 
        RowBox[{"a", ".", "b"}], ")"}], 
       RowBox[{"Norm", "[", "c", "]"}]}], "+", 
      RowBox[{
       RowBox[{"(", 
        RowBox[{"a", ".", "c"}], ")"}], 
       RowBox[{"Norm", "[", "b", "]"}]}], "+", 
      RowBox[{
       RowBox[{"(", 
        RowBox[{"b", ".", "c"}], ")"}], 
       RowBox[{"Norm", "[", "a", "]"}]}]}], "\[Equal]", "0"}], ",", "\[Pi]", 
    ",", 
    RowBox[{"2", 
     RowBox[{"ArcTan", "[", 
      RowBox[{
       RowBox[{"Abs", "[", 
        RowBox[{"a", ".", 
         RowBox[{"(", 
          RowBox[{"b", "\[Cross]", "c"}], ")"}]}], "]"}], "/", 
       RowBox[{"(", 
        RowBox[{
         RowBox[{
          RowBox[{"Norm", "[", "a", "]"}], 
          RowBox[{"Norm", "[", "b", "]"}], 
          RowBox[{"Norm", "[", "c", "]"}]}], "+", 
         RowBox[{
          RowBox[{"(", 
           RowBox[{"a", ".", "b"}], ")"}], 
          RowBox[{"Norm", "[", "c", "]"}]}], "+", 
         RowBox[{
          RowBox[{"(", 
           RowBox[{"a", ".", "c"}], ")"}], 
          RowBox[{"Norm", "[", "b", "]"}]}], "+", 
         RowBox[{
          RowBox[{"(", 
           RowBox[{"b", ".", "c"}], ")"}], 
          RowBox[{"Norm", "[", "a", "]"}]}]}], ")"}]}], "]"}]}]}], 
   "]"}]}]], "Input", "PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{
  RowBox[{"Filament", "[", 
   RowBox[{"a_", ",", "b_", ",", "c_", ",", "f_"}], "]"}], ":=", 
  RowBox[{"Polygon", "[", 
   RowBox[{"{", 
    RowBox[{
     RowBox[{"{", 
      RowBox[{"a", ",", 
       RowBox[{"a", "+", "f"}], ",", 
       RowBox[{"b", "+", "f"}], ",", "b"}], "}"}], ",", 
     RowBox[{"{", 
      RowBox[{"b", ",", 
       RowBox[{"b", "+", "f"}], ",", 
       RowBox[{"c", "+", "f"}], ",", "c"}], "}"}], ",", 
     RowBox[{"{", 
      RowBox[{"a", ",", 
       RowBox[{"a", "+", "f"}], ",", 
       RowBox[{"c", "+", "f"}], ",", "c"}], "}"}]}], "}"}], "]"}]}]], "Input",\
 "PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{
  RowBox[{"Wall", "[", 
   RowBox[{"a_", ",", "b_", ",", "fi1_", ",", "fi2_"}], "]"}], ":=", 
  RowBox[{"Polygon", "[", 
   RowBox[{"{", 
    RowBox[{
     RowBox[{"{", 
      RowBox[{"a", ",", 
       RowBox[{"a", "+", "fi1"}], ",", 
       RowBox[{"a", "+", "fi2"}]}], "}"}], ",", 
     RowBox[{"{", 
      RowBox[{"b", ",", 
       RowBox[{"b", "+", "fi1"}], ",", 
       RowBox[{"b", "+", "fi2"}]}], "}"}]}], "}"}], "]"}]}]], "Input", \
"PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{
  RowBox[{
   RowBox[{"make2pi", "[", "x_", "]"}], "=", 
   RowBox[{"If", "[", 
    RowBox[{
     RowBox[{"x", "<", "\[Pi]"}], ",", 
     RowBox[{
      RowBox[{"x", "/", "\[Pi]"}], "+", "2"}], ",", 
     RowBox[{"x", "/", "\[Pi]"}]}], "]"}]}], ";"}]], "Input", \
"PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{
  RowBox[{"area", "[", 
   RowBox[{"g1_", ",", "g2_", ",", "g3_", ",", "f_"}], "]"}], ":=", 
  RowBox[{"Module", "[", 
   RowBox[{
    RowBox[{"{", 
     RowBox[{"s12", ",", "s32", ",", "s31"}], "}"}], ",", 
    "\[IndentingNewLine]", 
    RowBox[{
     RowBox[{"s12", "=", 
      RowBox[{"Norm", "[", 
       RowBox[{"pp", "[", 
        RowBox[{
         RowBox[{"g2", "-", "g1"}], ",", "f"}], "]"}], "]"}]}], ";", 
     RowBox[{"s32", "=", 
      RowBox[{"Norm", "[", 
       RowBox[{"pp", "[", 
        RowBox[{
         RowBox[{"g3", "-", "g2"}], ",", "f"}], "]"}], "]"}]}], ";", 
     RowBox[{"s31", "=", 
      RowBox[{"Norm", "[", 
       RowBox[{"pp", "[", 
        RowBox[{
         RowBox[{"g3", "-", "g1"}], ",", "f"}], "]"}], "]"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"p", "=", 
      RowBox[{
       RowBox[{"(", 
        RowBox[{"s12", "+", "s32", "+", "s31"}], ")"}], "/", "2"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"Sqrt", "[", 
      RowBox[{"p", 
       RowBox[{"(", 
        RowBox[{"p", "-", "s12"}], ")"}], 
       RowBox[{"(", 
        RowBox[{"p", "-", "s32"}], ")"}], 
       RowBox[{"(", 
        RowBox[{"p", "-", "s31"}], ")"}]}], "]"}]}]}], "]"}]}]], "Input", \
"PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{
  RowBox[{"check3d", "[", 
   RowBox[{
   "out_", ",", "gi2_", ",", "gi3_", ",", "f1_", ",", "f2_", ",", "f3_", ",", 
    "f4_", ",", "a1_", ",", "a2_", ",", "a3_"}], "]"}], ":=", 
  RowBox[{"Module", "[", 
   RowBox[{
    RowBox[{"{", 
     RowBox[{"g1", ",", "g2", ",", "g3", ",", "g4", ",", "a4"}], "}"}], ",", 
    "\[IndentingNewLine]", 
    RowBox[{
     RowBox[{"g1", "=", 
      RowBox[{"{", 
       RowBox[{
        RowBox[{"out", "[", 
         RowBox[{"[", "1", "]"}], "]"}], ",", 
        RowBox[{"out", "[", 
         RowBox[{"[", "2", "]"}], "]"}], ",", 
        RowBox[{"out", "[", 
         RowBox[{"[", "3", "]"}], "]"}]}], "}"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"g2", "=", 
      RowBox[{"{", 
       RowBox[{
        RowBox[{"N", "[", 
         RowBox[{"gi2", "[", 
          RowBox[{"[", "1", "]"}], "]"}], "]"}], ",", 
        RowBox[{"N", "[", 
         RowBox[{"gi2", "[", 
          RowBox[{"[", "2", "]"}], "]"}], "]"}], ",", 
        RowBox[{"out", "[", 
         RowBox[{"[", "4", "]"}], "]"}]}], "}"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"g3", "=", 
      RowBox[{"{", 
       RowBox[{
        RowBox[{"N", "[", 
         RowBox[{"gi3", "[", 
          RowBox[{"[", "1", "]"}], "]"}], "]"}], ",", 
        RowBox[{"N", "[", 
         RowBox[{"gi3", "[", 
          RowBox[{"[", "2", "]"}], "]"}], "]"}], ",", 
        RowBox[{"out", "[", 
         RowBox[{"[", "5", "]"}], "]"}]}], "}"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"g4", "=", 
      RowBox[{"{", 
       RowBox[{"0", ",", "0", ",", "0"}], "}"}]}], ";", "\[IndentingNewLine]", 
     RowBox[{"a4", "=", 
      RowBox[{"Phi", "[", 
       RowBox[{
        RowBox[{"pp", "[", 
         RowBox[{
          RowBox[{"g2", "-", "g1"}], ",", "f4"}], "]"}], ",", 
        RowBox[{"pp", "[", 
         RowBox[{"f3", ",", "f4"}], "]"}]}], "]"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"Max", "[", 
      RowBox[{
       RowBox[{"{", 
        RowBox[{
         RowBox[{
          RowBox[{"ppd", "[", 
           RowBox[{"f1", ",", 
            RowBox[{"g4", "-", "g3"}], ",", "f2"}], "]"}], "-", 
          RowBox[{"Cos", "[", "a2", "]"}]}], ",", 
         RowBox[{
          RowBox[{"ppd", "[", 
           RowBox[{"f3", ",", 
            RowBox[{"g1", "-", "g4"}], ",", "f2"}], "]"}], "-", 
          RowBox[{"Cos", "[", "a2", "]"}]}], ",", 
         RowBox[{
          RowBox[{"ppd", "[", 
           RowBox[{"f4", ",", 
            RowBox[{"g3", "-", "g1"}], ",", "f2"}], "]"}], "-", 
          RowBox[{"Cos", "[", "a2", "]"}]}], ",", "\[IndentingNewLine]", 
         RowBox[{
          RowBox[{"ppd", "[", 
           RowBox[{"f2", ",", 
            RowBox[{"g4", "-", "g1"}], ",", "f3"}], "]"}], "-", 
          RowBox[{"Cos", "[", "a3", "]"}]}], ",", 
         RowBox[{
          RowBox[{"ppd", "[", 
           RowBox[{"f4", ",", 
            RowBox[{"g1", "-", "g2"}], ",", "f3"}], "]"}], "-", 
          RowBox[{"Cos", "[", "a3", "]"}]}], ",", 
         RowBox[{
          RowBox[{"ppd", "[", 
           RowBox[{"f1", ",", 
            RowBox[{"g2", "-", "g4"}], ",", "f3"}], "]"}], "-", 
          RowBox[{"Cos", "[", "a3", "]"}]}], ",", 
         RowBox[{
          RowBox[{"ppd", "[", 
           RowBox[{"f1", ",", 
            RowBox[{"g3", "-", "g2"}], ",", "f4"}], "]"}], "-", 
          RowBox[{"Cos", "[", "a4", "]"}]}], ",", 
         RowBox[{
          RowBox[{"ppd", "[", 
           RowBox[{"f2", ",", 
            RowBox[{"g1", "-", "g3"}], ",", "f4"}], "]"}], "-", 
          RowBox[{"Cos", "[", "a4", "]"}]}], ",", 
         RowBox[{
          RowBox[{"ppd", "[", 
           RowBox[{"f3", ",", 
            RowBox[{"g2", "-", "g1"}], ",", "f4"}], "]"}], "-", 
          RowBox[{"Cos", "[", "a4", "]"}]}]}], "}"}], "^", "2"}], "]"}]}]}], 
   "\[IndentingNewLine]", "]"}]}]], "Input", "PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{
  RowBox[{"solveit", "[", 
   RowBox[{
   "a1_", ",", "a2_", ",", "a3_", ",", "f2unnorm_", ",", "f3unnorm_", ",", 
    "f4unnorm_", ",", "folded_"}], "]"}], ":=", 
  RowBox[{"Module", "[", 
   RowBox[{
    RowBox[{"{", 
     RowBox[{
     "f1", ",", "f2", ",", "f3", ",", "f4", ",", "gi1", ",", "gi2", ",", 
      "gi3", ",", "gi4", ",", "g1", ",", "g2", ",", "g3", ",", "g4", ",", 
      "out1", ",", "g11", ",", "g12", ",", "g13", ",", "g23", ",", "g33"}], 
     "}"}], ",", "\[IndentingNewLine]", 
    RowBox[{
     RowBox[{"f1", "=", 
      RowBox[{"{", 
       RowBox[{"0", ",", "0", ",", "1"}], "}"}]}], ";", "\[IndentingNewLine]", 
     RowBox[{"f2", "=", 
      RowBox[{"f2unnorm", "/", 
       RowBox[{"Norm", "[", "f2unnorm", "]"}]}]}], ";", 
     RowBox[{"f3", "=", 
      RowBox[{"f3unnorm", "/", 
       RowBox[{"Norm", "[", "f3unnorm", "]"}]}]}], ";", 
     RowBox[{"f4", "=", 
      RowBox[{"f4unnorm", "/", 
       RowBox[{"Norm", "[", "f4unnorm", "]"}]}]}], ";", "\[IndentingNewLine]", 
     RowBox[{"gi1", "=", 
      RowBox[{"{", 
       RowBox[{"g11", ",", "g12", ",", "g13"}], "}"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"g2p1", "=", 
      RowBox[{"SecondProj", "[", 
       RowBox[{"1", ",", "a1", ",", "f1", ",", "f2", ",", "f3", ",", "f4"}], 
       "]"}]}], ";", "\[IndentingNewLine]", 
     RowBox[{"gi2", ":=", 
      RowBox[{"{", 
       RowBox[{
        RowBox[{"g2p1", "[", 
         RowBox[{"[", "1", "]"}], "]"}], ",", 
        RowBox[{"g2p1", "[", 
         RowBox[{"[", "2", "]"}], "]"}], ",", "g23"}], "}"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"gi3", ":=", 
      RowBox[{"{", 
       RowBox[{
        RowBox[{"Cos", "[", "a1", "]"}], ",", 
        RowBox[{"Sin", "[", "a1", "]"}], ",", "g33"}], "}"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"gi4", "=", 
      RowBox[{"{", 
       RowBox[{"0", ",", "0", ",", "0"}], "}"}]}], ";", "\[IndentingNewLine]", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{
       "g11guess", ",", "g12guess", ",", "g13guess", ",", "g23guess", ",", 
        "g33guess"}], "}"}], "=", 
      RowBox[{"If", "[", 
       RowBox[{"folded", ",", "\[IndentingNewLine]", 
        RowBox[{"-", 
         RowBox[{"{", 
          RowBox[{"0", ",", "0.9", ",", 
           RowBox[{"-", "0.53"}], ",", "0.18", ",", "0.354"}], "}"}]}], ",", 
        RowBox[{"{", 
         RowBox[{"0", ",", "0.9", ",", 
          RowBox[{"-", "0.53"}], ",", "0.18", ",", "0.354"}], "}"}]}], 
       "]"}]}], ";", "\[IndentingNewLine]", 
     RowBox[{"out1", "=", 
      RowBox[{
       RowBox[{"{", 
        RowBox[{"g11", ",", "g12", ",", "g13", ",", "g23", ",", "g33"}], 
        "}"}], "/.", 
       RowBox[{"FindRoot", "[", 
        RowBox[{
         RowBox[{"{", 
          RowBox[{
           RowBox[{
            RowBox[{"ppd", "[", 
             RowBox[{"f1", ",", 
              RowBox[{"gi4", "-", "gi3"}], ",", "f2"}], "]"}], "\[Equal]", 
            RowBox[{"Cos", "[", "a2", "]"}]}], ",", 
           RowBox[{
            RowBox[{"ppd", "[", 
             RowBox[{"f3", ",", 
              RowBox[{"gi1", "-", "gi4"}], ",", "f2"}], "]"}], "\[Equal]", 
            RowBox[{"Cos", "[", "a2", "]"}]}], ",", 
           RowBox[{
            RowBox[{"ppd", "[", 
             RowBox[{"f4", ",", 
              RowBox[{"gi3", "-", "gi1"}], ",", "f2"}], "]"}], "\[Equal]", 
            RowBox[{"Cos", "[", "a2", "]"}]}], ",", "\[IndentingNewLine]", 
           RowBox[{
            RowBox[{"ppd", "[", 
             RowBox[{"f2", ",", 
              RowBox[{"gi4", "-", "gi1"}], ",", "f3"}], "]"}], "\[Equal]", 
            RowBox[{"Cos", "[", "a3", "]"}]}], ",", 
           RowBox[{
            RowBox[{"ppd", "[", 
             RowBox[{"f4", ",", 
              RowBox[{"gi1", "-", "gi2"}], ",", "f3"}], "]"}], "==", 
            RowBox[{"Cos", "[", "a3", "]"}]}]}], "}"}], ",", 
         RowBox[{"{", 
          RowBox[{
           RowBox[{"{", 
            RowBox[{"g11", ",", "g11guess"}], "}"}], ",", 
           RowBox[{"{", 
            RowBox[{"g12", ",", "g12guess"}], "}"}], ",", 
           RowBox[{"{", 
            RowBox[{"g13", ",", "g13guess"}], "}"}], ",", 
           RowBox[{"{", 
            RowBox[{"g23", ",", "g23guess"}], "}"}], ",", 
           RowBox[{"{", 
            RowBox[{"g33", ",", "g33guess"}], "}"}]}], "}"}]}], "]"}]}]}], 
     ";", "\[IndentingNewLine]", 
     RowBox[{"out1", "=", 
      RowBox[{"If", "[", 
       RowBox[{
        RowBox[{
         RowBox[{"check3d", "[", 
          RowBox[{
          "out1", ",", "gi2", ",", "gi3", ",", "f1", ",", "f2", ",", "f3", 
           ",", "f4", ",", "a1", ",", "a2", ",", "a3"}], "]"}], "<", 
         RowBox[{"10", "^", 
          RowBox[{"(", 
           RowBox[{"-", "10"}], ")"}]}]}], ",", "out1", ",", 
        "\[IndentingNewLine]", 
        RowBox[{
         RowBox[{"{", 
          RowBox[{"g11", ",", "g12", ",", "g13", ",", "g23", ",", "g33"}], 
          "}"}], "/.", 
         RowBox[{"FindRoot", "[", 
          RowBox[{
           RowBox[{"{", 
            RowBox[{
             RowBox[{
              RowBox[{"ppd", "[", 
               RowBox[{"f1", ",", 
                RowBox[{"gi4", "-", "gi3"}], ",", "f2"}], "]"}], "\[Equal]", 
              RowBox[{"Cos", "[", "a2", "]"}]}], ",", 
             RowBox[{
              RowBox[{"ppd", "[", 
               RowBox[{"f3", ",", 
                RowBox[{"gi1", "-", "gi4"}], ",", "f2"}], "]"}], "\[Equal]", 
              RowBox[{"Cos", "[", "a2", "]"}]}], ",", 
             RowBox[{
              RowBox[{"ppd", "[", 
               RowBox[{"f4", ",", 
                RowBox[{"gi3", "-", "gi1"}], ",", "f2"}], "]"}], "\[Equal]", 
              RowBox[{"Cos", "[", "a2", "]"}]}], ",", "\[IndentingNewLine]", 
             RowBox[{
              RowBox[{"ppd", "[", 
               RowBox[{"f2", ",", 
                RowBox[{"gi4", "-", "gi1"}], ",", "f3"}], "]"}], "\[Equal]", 
              RowBox[{"Cos", "[", "a3", "]"}]}], ",", 
             RowBox[{
              RowBox[{"ppd", "[", 
               RowBox[{"f1", ",", 
                RowBox[{"gi2", "-", "gi4"}], ",", "f3"}], "]"}], "==", 
              RowBox[{"Cos", "[", "a3", "]"}]}]}], "}"}], ",", 
           RowBox[{"{", 
            RowBox[{
             RowBox[{"{", 
              RowBox[{"g11", ",", "g11guess"}], "}"}], ",", 
             RowBox[{"{", 
              RowBox[{"g12", ",", "g12guess"}], "}"}], ",", 
             RowBox[{"{", 
              RowBox[{"g13", ",", "g13guess"}], "}"}], ",", 
             RowBox[{"{", 
              RowBox[{"g23", ",", "g23guess"}], "}"}], ",", 
             RowBox[{"{", 
              RowBox[{"g33", ",", "g33guess"}], "}"}]}], "}"}]}], "]"}]}]}], 
       "]"}]}], ";", "\[IndentingNewLine]", 
     RowBox[{"out1", "=", 
      RowBox[{"If", "[", 
       RowBox[{
        RowBox[{
         RowBox[{"check3d", "[", 
          RowBox[{
          "out1", ",", "gi2", ",", "gi3", ",", "f1", ",", "f2", ",", "f3", 
           ",", "f4", ",", "a1", ",", "a2", ",", "a3"}], "]"}], "<", 
         RowBox[{"10", "^", 
          RowBox[{"(", 
           RowBox[{"-", "10"}], ")"}]}]}], ",", "out1", ",", 
        "\[IndentingNewLine]", 
        RowBox[{
         RowBox[{"{", 
          RowBox[{"g11", ",", "g12", ",", "g13", ",", "g23", ",", "g33"}], 
          "}"}], "/.", 
         RowBox[{"FindRoot", "[", 
          RowBox[{
           RowBox[{"{", 
            RowBox[{
             RowBox[{
              RowBox[{"ppd", "[", 
               RowBox[{"f1", ",", 
                RowBox[{"gi4", "-", "gi3"}], ",", "f2"}], "]"}], "\[Equal]", 
              RowBox[{"Cos", "[", "a2", "]"}]}], ",", 
             RowBox[{
              RowBox[{"ppd", "[", 
               RowBox[{"f3", ",", 
                RowBox[{"gi1", "-", "gi4"}], ",", "f2"}], "]"}], "\[Equal]", 
              RowBox[{"Cos", "[", "a2", "]"}]}], ",", 
             RowBox[{
              RowBox[{"ppd", "[", 
               RowBox[{"f4", ",", 
                RowBox[{"gi3", "-", "gi1"}], ",", "f2"}], "]"}], "\[Equal]", 
              RowBox[{"Cos", "[", "a2", "]"}]}], ",", "\[IndentingNewLine]", 
             RowBox[{
              RowBox[{"ppd", "[", 
               RowBox[{"f1", ",", 
                RowBox[{"gi2", "-", "gi4"}], ",", "f3"}], "]"}], "\[Equal]", 
              RowBox[{"Cos", "[", "a3", "]"}]}], ",", 
             RowBox[{
              RowBox[{"ppd", "[", 
               RowBox[{"f4", ",", 
                RowBox[{"gi1", "-", "gi2"}], ",", "f3"}], "]"}], "==", 
              RowBox[{"Cos", "[", "a3", "]"}]}]}], "}"}], ",", 
           RowBox[{"{", 
            RowBox[{
             RowBox[{"{", 
              RowBox[{"g11", ",", "g11guess"}], "}"}], ",", 
             RowBox[{"{", 
              RowBox[{"g12", ",", "g12guess"}], "}"}], ",", 
             RowBox[{"{", 
              RowBox[{"g13", ",", "g13guess"}], "}"}], ",", 
             RowBox[{"{", 
              RowBox[{"g23", ",", "g23guess"}], "}"}], ",", 
             RowBox[{"{", 
              RowBox[{"g33", ",", "g33guess"}], "}"}]}], "}"}]}], "]"}]}]}], 
       "]"}]}], ";", "\[IndentingNewLine]", 
     RowBox[{"finalcheck", "=", 
      RowBox[{"check3d", "[", 
       RowBox[{
       "out1", ",", "gi2", ",", "gi3", ",", "f1", ",", "f2", ",", "f3", ",", 
        "f4", ",", "a1", ",", "a2", ",", "a3"}], "]"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"g1", "=", 
      RowBox[{"{", 
       RowBox[{
        RowBox[{"out1", "[", 
         RowBox[{"[", "1", "]"}], "]"}], ",", 
        RowBox[{"out1", "[", 
         RowBox[{"[", "2", "]"}], "]"}], ",", 
        RowBox[{"out1", "[", 
         RowBox[{"[", "3", "]"}], "]"}]}], "}"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"g2", "=", 
      RowBox[{"{", 
       RowBox[{
        RowBox[{"N", "[", 
         RowBox[{"gi2", "[", 
          RowBox[{"[", "1", "]"}], "]"}], "]"}], ",", 
        RowBox[{"N", "[", 
         RowBox[{"gi2", "[", 
          RowBox[{"[", "2", "]"}], "]"}], "]"}], ",", 
        RowBox[{"out1", "[", 
         RowBox[{"[", "4", "]"}], "]"}]}], "}"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"g3", "=", 
      RowBox[{"{", 
       RowBox[{
        RowBox[{"N", "[", 
         RowBox[{"gi3", "[", 
          RowBox[{"[", "1", "]"}], "]"}], "]"}], ",", 
        RowBox[{"N", "[", 
         RowBox[{"gi3", "[", 
          RowBox[{"[", "2", "]"}], "]"}], "]"}], ",", 
        RowBox[{"out1", "[", 
         RowBox[{"[", "5", "]"}], "]"}]}], "}"}]}], ";", 
     "\[IndentingNewLine]", 
     RowBox[{"g4", "=", "gi4"}], ";", "\[IndentingNewLine]", 
     RowBox[{"{", 
      RowBox[{"g1", ",", "g2", ",", "g3", ",", "g4"}], "}"}]}]}], 
   "]"}]}]], "Input", "PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{
  RowBox[{"ShowTet", "[", 
   RowBox[{
   "a1_", ",", "a2_", ",", "a3_", ",", "f2unnorm_", ",", "f3unnorm_", ",", 
    "f4unnorm_", ",", "outputstring_"}], "]"}], ":=", 
  RowBox[{"ReleaseHold", "[", 
   RowBox[{"Module", "[", 
    RowBox[{
     RowBox[{"{", 
      RowBox[{"go1", ",", "go2", ",", "go3", ",", "go4"}], "}"}], ",", 
     "\[IndentingNewLine]", 
     RowBox[{
      RowBox[{"f1", "=", 
       RowBox[{"{", 
        RowBox[{"0", ",", "0", ",", "1"}], "}"}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"f2", "=", 
       RowBox[{"f2unnorm", "/", 
        RowBox[{"Norm", "[", "f2unnorm", "]"}]}]}], ";", 
      RowBox[{"f3", "=", 
       RowBox[{"f3unnorm", "/", 
        RowBox[{"Norm", "[", "f3unnorm", "]"}]}]}], ";", 
      RowBox[{"f4", "=", 
       RowBox[{"f4unnorm", "/", 
        RowBox[{"Norm", "[", "f4unnorm", "]"}]}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{
       RowBox[{"{", 
        RowBox[{"go1", ",", "go2", ",", "go3", ",", "go4"}], "}"}], "=", 
       RowBox[{"solveit", "[", 
        RowBox[{
        "a1", ",", "a2", ",", "a3", ",", "f2unnorm", ",", "f3unnorm", ",", 
         "f4unnorm", ",", "False"}], "]"}]}], ";", "\[IndentingNewLine]", 
      RowBox[{
       RowBox[{"{", 
        RowBox[{"ge1", ",", "ge2", ",", "ge3", ",", "ge4"}], "}"}], "=", 
       RowBox[{"solveit", "[", 
        RowBox[{
         RowBox[{"-", "a1"}], ",", 
         RowBox[{"-", "a2"}], ",", 
         RowBox[{"-", "a3"}], ",", "f2unnorm", ",", "f3unnorm", ",", 
         "f4unnorm", ",", "True"}], "]"}]}], ";", "\[IndentingNewLine]", 
      RowBox[{"a4", "=", 
       RowBox[{"Phi", "[", 
        RowBox[{
         RowBox[{"pp", "[", 
          RowBox[{
           RowBox[{"go2", "-", "go1"}], ",", "f4"}], "]"}], ",", 
         RowBox[{"pp", "[", 
          RowBox[{"f3", ",", "f4"}], "]"}]}], "]"}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"ae4", "=", 
       RowBox[{"Phi", "[", 
        RowBox[{
         RowBox[{"pp", "[", 
          RowBox[{
           RowBox[{"ge2", "-", "ge1"}], ",", "f4"}], "]"}], ",", 
         RowBox[{"pp", "[", 
          RowBox[{"f3", ",", "f4"}], "]"}]}], "]"}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"\[CapitalOmega]1", "=", 
       RowBox[{"make2pi", "[", 
        RowBox[{
         RowBox[{"sr", "[", 
          RowBox[{"f2", ",", "f3", ",", "f4"}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f2", ",", 
           RowBox[{"go4", "-", "go1"}], ",", 
           RowBox[{"go3", "-", "go1"}]}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f3", ",", 
           RowBox[{"go2", "-", "go1"}], ",", 
           RowBox[{"go4", "-", "go1"}]}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f4", ",", 
           RowBox[{"go2", "-", "go1"}], ",", 
           RowBox[{"go3", "-", "go1"}]}], "]"}]}], "]"}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"\[CapitalOmega]2", "=", 
       RowBox[{"make2pi", "[", 
        RowBox[{
         RowBox[{"sr", "[", 
          RowBox[{"f3", ",", "f4", ",", "f1"}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f3", ",", 
           RowBox[{"go1", "-", "go2"}], ",", 
           RowBox[{"go4", "-", "go2"}]}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f4", ",", 
           RowBox[{"go3", "-", "go2"}], ",", 
           RowBox[{"go1", "-", "go2"}]}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f1", ",", 
           RowBox[{"go3", "-", "go2"}], ",", 
           RowBox[{"go4", "-", "go2"}]}], "]"}]}], "]"}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"\[CapitalOmega]3", "=", 
       RowBox[{"make2pi", "[", 
        RowBox[{
         RowBox[{"sr", "[", 
          RowBox[{"f4", ",", "f1", ",", "f2"}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f4", ",", 
           RowBox[{"go2", "-", "go3"}], ",", 
           RowBox[{"go1", "-", "go3"}]}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f1", ",", 
           RowBox[{"go4", "-", "go3"}], ",", 
           RowBox[{"go2", "-", "go3"}]}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f2", ",", 
           RowBox[{"go4", "-", "go3"}], ",", 
           RowBox[{"go1", "-", "go3"}]}], "]"}]}], "]"}]}], ";", 
      RowBox[{"\[CapitalOmega]4", "=", 
       RowBox[{"make2pi", "[", 
        RowBox[{
         RowBox[{"sr", "[", 
          RowBox[{"f1", ",", "f2", ",", "f3"}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f1", ",", 
           RowBox[{"go3", "-", "go4"}], ",", 
           RowBox[{"go2", "-", "go4"}]}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f2", ",", 
           RowBox[{"go1", "-", "go4"}], ",", 
           RowBox[{"go3", "-", "go4"}]}], "]"}], "+", 
         RowBox[{"sr", "[", 
          RowBox[{"f3", ",", 
           RowBox[{"go1", "-", "go4"}], ",", 
           RowBox[{"go2", "-", "go4"}]}], "]"}]}], "]"}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"a4cot", "=", 
       RowBox[{"-", 
        RowBox[{"ArcCot", "[", 
         RowBox[{
          RowBox[{"Cot", "[", "a1", "]"}], "+", 
          RowBox[{"Cot", "[", "a2", "]"}], "+", 
          RowBox[{"Cot", "[", "a3", "]"}]}], "]"}]}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"a4cot", "=", 
       RowBox[{"N", "[", 
        RowBox[{"If", "[", 
         RowBox[{
          RowBox[{"a4cot", "<", "0"}], ",", 
          RowBox[{"a4cot", "+", "\[Pi]"}], ",", "a4cot"}], "]"}], "]"}]}], 
      ";", "\[IndentingNewLine]", 
      RowBox[{"g1", "=", "go1"}], ";", 
      RowBox[{"g2", "=", "go2"}], ";", 
      RowBox[{"g3", "=", "go3"}], ";", 
      RowBox[{"g4", "=", "go4"}], ";", "\[IndentingNewLine]", 
      RowBox[{"M", "=", 
       RowBox[{
        RowBox[{"Transpose", "[", 
         RowBox[{"-", 
          RowBox[{"{", 
           RowBox[{"ge1", ",", "ge2", ",", "ge3"}], "}"}]}], "]"}], ".", 
        RowBox[{"Inverse", "[", 
         RowBox[{"Transpose", "[", 
          RowBox[{"{", 
           RowBox[{"go1", ",", "go2", ",", "go3"}], "}"}], "]"}], "]"}]}]}], 
      ";", "\[IndentingNewLine]", 
      RowBox[{
       RowBox[{"{", 
        RowBox[{"q", ",", "w", ",", "v"}], "}"}], "=", 
       RowBox[{"SingularValueDecomposition", "[", "M", "]"}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"rotangle", "=", 
       RowBox[{"ArcCos", "[", 
        RowBox[{
         RowBox[{"(", 
          RowBox[{
           RowBox[{"Tr", "[", 
            RowBox[{"q", ".", 
             RowBox[{"Transpose", "[", "v", "]"}]}], "]"}], "-", "1"}], ")"}],
          "/", "2"}], "]"}]}], ";", "\[IndentingNewLine]", 
      RowBox[{"rotvecteigen", "=", 
       RowBox[{
        RowBox[{"Re", "[", 
         RowBox[{
          RowBox[{"Eigenvectors", "[", "M", "]"}], "[", 
          RowBox[{"[", 
           RowBox[{"FirstPosition", "[", 
            RowBox[{
             RowBox[{"Eigenvalues", "[", "M", "]"}], ",", 
             RowBox[{"n_", " ", "/;", 
              RowBox[{
               RowBox[{"Re", "[", "n", "]"}], "\[Equal]", "n"}]}]}], "]"}], 
           "]"}], "]"}], "]"}], "[", 
        RowBox[{"[", "1", "]"}], "]"}]}], ";", "\[IndentingNewLine]", 
      RowBox[{
       RowBox[{"{", 
        RowBox[{"q", ",", "w", ",", "v"}], "}"}], "=", 
       RowBox[{"SingularValueDecomposition", "[", "M", "]"}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"rotangle", "=", 
       RowBox[{"ArcCos", "[", 
        RowBox[{
         RowBox[{"(", 
          RowBox[{
           RowBox[{"Tr", "[", "M", "]"}], "-", "1"}], ")"}], "/", "2"}], 
        "]"}]}], ";", "\[IndentingNewLine]", 
      RowBox[{"rotanglesvd", "=", 
       RowBox[{"ArcCos", "[", 
        RowBox[{
         RowBox[{"(", 
          RowBox[{
           RowBox[{"Tr", "[", 
            RowBox[{"q", ".", 
             RowBox[{"Transpose", "[", "v", "]"}]}], "]"}], "-", "1"}], ")"}],
          "/", "2"}], "]"}]}], ";", "\[IndentingNewLine]", 
      RowBox[{"rotvect", "=", 
       RowBox[{"If", "[", 
        RowBox[{
         RowBox[{"rotangle", ">", "0"}], ",", 
         RowBox[{
          RowBox[{"{", 
           RowBox[{
            RowBox[{
             RowBox[{"M", "[", 
              RowBox[{"[", 
               RowBox[{"3", ",", "2"}], "]"}], "]"}], "-", 
             RowBox[{"M", "[", 
              RowBox[{"[", 
               RowBox[{"2", ",", "3"}], "]"}], "]"}]}], ",", 
            RowBox[{
             RowBox[{"M", "[", 
              RowBox[{"[", 
               RowBox[{"1", ",", "3"}], "]"}], "]"}], "-", 
             RowBox[{"M", "[", 
              RowBox[{"[", 
               RowBox[{"3", ",", "1"}], "]"}], "]"}]}], ",", 
            RowBox[{
             RowBox[{"M", "[", 
              RowBox[{"[", 
               RowBox[{"2", ",", "1"}], "]"}], "]"}], "-", 
             RowBox[{"M", "[", 
              RowBox[{"[", 
               RowBox[{"1", ",", "2"}], "]"}], "]"}]}]}], "}"}], "/", 
          RowBox[{"(", 
           RowBox[{"2", " ", 
            RowBox[{"Sin", "[", "rotangle", "]"}]}], ")"}]}], ",", 
         "\[IndentingNewLine]", 
         RowBox[{"{", 
          RowBox[{"0", ",", "0", ",", "0"}], "}"}]}], "]"}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"area1", "=", 
       RowBox[{"area", "[", 
        RowBox[{"g2", ",", "g3", ",", "g4", ",", "f1"}], "]"}]}], ";", 
      RowBox[{"area2", "=", 
       RowBox[{"area", "[", 
        RowBox[{"g3", ",", "g4", ",", "g1", ",", "f2"}], "]"}]}], ";", 
      RowBox[{"area3", "=", 
       RowBox[{"area", "[", 
        RowBox[{"g4", ",", "g1", ",", "g2", ",", "f3"}], "]"}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"area4", "=", 
       RowBox[{"area", "[", 
        RowBox[{"g1", ",", "g2", ",", "g3", ",", "f4"}], "]"}]}], ";", 
      "\[IndentingNewLine]", 
      RowBox[{"totarea", "=", 
       RowBox[{"area1", "+", "area2", "+", "area3", "+", "area4"}]}], ";", 
      "\[IndentingNewLine]", "outputstring"}]}], "\[IndentingNewLine]", "]"}],
    "]"}]}]], "Input", "PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData[
 RowBox[{"regang", "=", 
  RowBox[{"N", "[", 
   RowBox[{
    RowBox[{"ArcCos", "[", 
     RowBox[{
      RowBox[{"-", "1"}], "/", "3"}], "]"}], "/", "\[Pi]"}], "]"}]}]], "Input",\
 "PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],

Cell[BoxData["0.6081734479693928`"], "Output", "PluginEmbeddedContent",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}]
}, Closed]],

Cell[CellGroupData[{

Cell[BoxData[
 RowBox[{"Manipulate", "[", 
  RowBox[{
   RowBox[{"Quiet", "[", 
    RowBox[{"ShowTet", "[", 
     RowBox[{
      RowBox[{"\[Pi]", " ", "\[Alpha]1"}], ",", 
      RowBox[{"\[Pi]", " ", "\[Alpha]2"}], ",", 
      RowBox[{"\[Pi]", " ", "\[Alpha]3"}], ",", 
      RowBox[{"{", 
       RowBox[{
        RowBox[{"Sin", "[", 
         RowBox[{"\[Theta]2", " ", "\[Pi]"}], "]"}], ",", "0", ",", 
        RowBox[{"Cos", "[", 
         RowBox[{"\[Theta]2", " ", "\[Pi]"}], "]"}]}], "}"}], ",", 
      RowBox[{"{", 
       RowBox[{
        RowBox[{
         RowBox[{"Sin", "[", 
          RowBox[{"\[Theta]3", " ", "\[Pi]"}], "]"}], 
         RowBox[{"Cos", "[", 
          RowBox[{"\[Phi]3", " ", "\[Pi]"}], "]"}]}], ",", 
        RowBox[{
         RowBox[{"Sin", "[", 
          RowBox[{"\[Theta]3", " ", "\[Pi]"}], "]"}], 
         RowBox[{"Sin", "[", 
          RowBox[{"\[Phi]3", " ", "\[Pi]"}], "]"}]}], ",", 
        RowBox[{"Cos", "[", 
         RowBox[{"\[Theta]3", " ", "\[Pi]"}], "]"}]}], "}"}], ",", 
      RowBox[{"{", 
       RowBox[{
        RowBox[{
         RowBox[{"Sin", "[", 
          RowBox[{"\[Theta]4", " ", "\[Pi]"}], "]"}], 
         RowBox[{"Cos", "[", 
          RowBox[{"\[Phi]4", " ", "\[Pi]"}], "]"}]}], ",", 
        RowBox[{
         RowBox[{"Sin", "[", 
          RowBox[{"\[Theta]4", " ", "\[Pi]"}], "]"}], 
         RowBox[{"Sin", "[", 
          RowBox[{"\[Phi]4", " ", "\[Pi]"}], "]"}]}], ",", 
        RowBox[{"Cos", "[", 
         RowBox[{"\[Theta]4", " ", "\[Pi]"}], "]"}]}], "}"}], ",", 
      RowBox[{"Hold", "[", 
       RowBox[{
        RowBox[{"R", "=", 
         RowBox[{"RotationTransform", "[", 
          RowBox[{
           RowBox[{"rotangle", "*", "progress"}], ",", "rotvect"}], "]"}]}], 
        ";", "\[IndentingNewLine]", 
        RowBox[{
         RowBox[{"{", 
          RowBox[{"gi1", ",", "gi2", ",", "gi3"}], "}"}], "=", 
         RowBox[{"If", "[", 
          RowBox[{
           RowBox[{"interptype", "\[Equal]", "0"}], ",", 
           "\[IndentingNewLine]", 
           RowBox[{"{", 
            RowBox[{
             RowBox[{
              RowBox[{"(", 
               RowBox[{"1", "-", 
                RowBox[{"2", "progress"}]}], ")"}], " ", 
              RowBox[{"R", "[", "g1", "]"}]}], ",", 
             RowBox[{
              RowBox[{"(", 
               RowBox[{"1", "-", 
                RowBox[{"2", "progress"}]}], ")"}], 
              RowBox[{"R", "[", "g2", "]"}]}], ",", 
             RowBox[{
              RowBox[{"(", 
               RowBox[{"1", "-", 
                RowBox[{"2", "progress"}]}], ")"}], 
              RowBox[{"R", "[", "g3", "]"}]}]}], "}"}], ",", 
           "\[IndentingNewLine]", 
           RowBox[{"{", 
            RowBox[{
             RowBox[{
              RowBox[{
               RowBox[{"(", 
                RowBox[{"1", "-", "progress"}], ")"}], "g1"}], "+", 
              RowBox[{"progress", " ", "ge1"}]}], ",", 
             RowBox[{
              RowBox[{
               RowBox[{"(", 
                RowBox[{"1", "-", "progress"}], ")"}], "g2"}], "+", 
              RowBox[{"progress", " ", "ge2"}]}], ",", 
             RowBox[{
              RowBox[{
               RowBox[{"(", 
                RowBox[{"1", "-", "progress"}], ")"}], "g3"}], "+", 
              RowBox[{"progress", " ", "ge3"}]}]}], "}"}]}], "]"}]}], ";", 
        "\[IndentingNewLine]", 
        RowBox[{"gi4", "=", "g4"}], ";", "\[IndentingNewLine]", 
        RowBox[{"If", "[", 
         RowBox[{
          RowBox[{"finalcheck", "<", 
           RowBox[{"10", "^", 
            RowBox[{"(", 
             RowBox[{"-", "10"}], ")"}]}]}], ",", 
          RowBox[{"Graphics3D", "[", 
           RowBox[{
            RowBox[{"{", 
             RowBox[{
              RowBox[{"{", 
               RowBox[{"LightYellow", ",", 
                RowBox[{"Opacity", "[", "NodeOpacity", "]"}], ",", 
                RowBox[{"EdgeForm", "[", 
                 RowBox[{"{", 
                  RowBox[{"Black", ",", 
                   RowBox[{"Opacity", "[", "NodeOpacity", "]"}]}], "}"}], 
                 "]"}], ",", 
                RowBox[{"Tetrahedron", "[", 
                 RowBox[{"{", 
                  RowBox[{"gi1", ",", "gi2", ",", "gi3", ",", "gi4"}], "}"}], 
                 "]"}]}], "}"}], ",", 
              RowBox[{"{", 
               RowBox[{"Green", ",", 
                RowBox[{"Opacity", "[", "FilamentOpacity", "]"}], ",", 
                RowBox[{"EdgeForm", "[", 
                 RowBox[{"{", 
                  RowBox[{"Black", ",", 
                   RowBox[{"Opacity", "[", "FilamentOpacity", "]"}]}], "}"}], 
                 "]"}], ",", 
                RowBox[{"Filament", "[", 
                 RowBox[{"gi1", ",", "gi2", ",", "gi3", ",", 
                  RowBox[{"4", "f4"}]}], "]"}], ",", 
                RowBox[{"Filament", "[", 
                 RowBox[{"gi2", ",", "gi3", ",", "gi4", ",", 
                  RowBox[{"4", "f1"}]}], "]"}], ",", 
                RowBox[{"Filament", "[", 
                 RowBox[{"gi3", ",", "gi4", ",", "gi1", ",", 
                  RowBox[{"4", "f2"}]}], "]"}], ",", 
                RowBox[{"Filament", "[", 
                 RowBox[{"gi4", ",", "gi1", ",", "gi2", ",", 
                  RowBox[{"4", "f3"}]}], "]"}]}], "}"}], ",", 
              "\[IndentingNewLine]", 
              RowBox[{"{", 
               RowBox[{"Blue", ",", 
                RowBox[{"Opacity", "[", "WallOpacity", "]"}], ",", 
                RowBox[{"EdgeForm", "[", 
                 RowBox[{"{", 
                  RowBox[{"Black", ",", 
                   RowBox[{"Opacity", "[", "WallOpacity", "]"}]}], "}"}], 
                 "]"}], ",", 
                RowBox[{"Wall", "[", 
                 RowBox[{"gi1", ",", "gi2", ",", 
                  RowBox[{"4", "f3"}], ",", 
                  RowBox[{"4", "f4"}]}], "]"}], ",", 
                RowBox[{"Wall", "[", 
                 RowBox[{"gi1", ",", "gi3", ",", 
                  RowBox[{"4", "f2"}], ",", 
                  RowBox[{"4", "f4"}]}], "]"}], ",", 
                RowBox[{"Wall", "[", 
                 RowBox[{"gi1", ",", "gi4", ",", 
                  RowBox[{"4", "f2"}], ",", 
                  RowBox[{"4", "f3"}]}], "]"}], ",", 
                RowBox[{"Wall", "[", 
                 RowBox[{"gi2", ",", "gi3", ",", 
                  RowBox[{"4", "f1"}], ",", 
                  RowBox[{"4", "f4"}]}], "]"}], ",", 
                RowBox[{"Wall", "[", 
                 RowBox[{"gi2", ",", "gi4", ",", 
                  RowBox[{"4", "f1"}], ",", 
                  RowBox[{"4", "f3"}]}], "]"}], ",", 
                RowBox[{"Wall", "[", 
                 RowBox[{"gi3", ",", "gi4", ",", 
                  RowBox[{"4", "f1"}], ",", 
                  RowBox[{"4", "f2"}]}], "]"}]}], "}"}], ",", 
              "\[IndentingNewLine]", 
              RowBox[{"{", 
               RowBox[{"Black", ",", 
                RowBox[{"Text", "[", 
                 RowBox[{"\"\<f1\>\"", ",", 
                  RowBox[{"3", "f1"}]}], "]"}], ",", 
                RowBox[{"Text", "[", 
                 RowBox[{"\"\<f2\>\"", ",", 
                  RowBox[{"3", "f2"}]}], "]"}], ",", 
                RowBox[{"Text", "[", 
                 RowBox[{"\"\<f3\>\"", ",", 
                  RowBox[{"3", "f3"}]}], "]"}], ",", 
                RowBox[{"Text", "[", 
                 RowBox[{"\"\<f4\>\"", ",", 
                  RowBox[{"3", "f4"}]}], "]"}]}], "}"}], ",", 
              RowBox[{"{", 
               RowBox[{"Blue", ",", 
                RowBox[{"Text", "[", 
                 RowBox[{"\"\<g1\>\"", ",", "gi1"}], "]"}], ",", 
                RowBox[{"Text", "[", 
                 RowBox[{"\"\<g2\>\"", ",", "gi2"}], "]"}], ",", 
                RowBox[{"Text", "[", 
                 RowBox[{"\"\<g3\>\"", ",", "gi3"}], "]"}], ",", 
                RowBox[{"Text", "[", 
                 RowBox[{"\"\<g4\>\"", ",", "gi4"}], "]"}]}], "}"}], ",", 
              RowBox[{"{", 
               RowBox[{"Thick", ",", "Red", ",", 
                RowBox[{"Arrow", "[", 
                 RowBox[{"{", 
                  RowBox[{"gi4", ",", 
                   RowBox[{"4", "rotvect"}]}], "}"}], "]"}]}], "}"}]}], "}"}],
             ",", 
            RowBox[{"ImageSize", "->", "Full"}]}], "]"}], ",", 
          RowBox[{"Style", "[", 
           RowBox[{"\"\<No solution found\>\"", ",", "Bold"}], "]"}]}], 
         "]"}]}], "]"}]}], "]"}], "]"}], ",", "\[IndentingNewLine]", 
   RowBox[{"Style", "[", 
    RowBox[{"\"\<Tetrahedral Collapse Model v.0.2.\>\"", ",", "Bold"}], "]"}],
    ",", "\"\<To go from the initial to final state,\>\"", ",", 
   "\"\<slide 'Progress' right to 1.\>\"", ",", 
   "\"\<The red arrow shows the axis of rotation.\>\"", ",", 
   "\[IndentingNewLine]", "\"\<Initial guesses are fixed;\>\"", ",", 
   "\"\<some combinations of parameters will not give a\>\"", ",", 
   "\"\<valid solution without tweaking the guess.\>\"", ",", 
   "\[IndentingNewLine]", "\"\<\>\"", ",", "\[IndentingNewLine]", 
   RowBox[{"Style", "[", 
    RowBox[{"\"\<Filament Rotation Angles\>\"", ",", "Bold"}], "]"}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{"\[Alpha]1", ",", 
        RowBox[{"1", "/", "3"}], ",", 
        "\"\<\!\(\*SubscriptBox[\(\[Alpha]\), \(1\)]\)/\[Pi]\>\""}], "}"}], 
      ",", "0", ",", 
      RowBox[{"1", "/", "2"}], ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{"\[Alpha]2", ",", 
        RowBox[{"1", "/", "3"}], ",", 
        "\"\<\!\(\*SubscriptBox[\(\[Alpha]\), \(2\)]\)/\[Pi]\>\""}], "}"}], 
      ",", "0", ",", 
      RowBox[{"1", "/", "2"}], ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{"\[Alpha]3", ",", 
        RowBox[{"1", "/", "3"}], ",", 
        "\"\<\!\(\*SubscriptBox[\(\[Alpha]\), \(3\)]\)/\[Pi]\>\""}], "}"}], 
      ",", "0", ",", 
      RowBox[{"1", "/", "2"}], ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   "\[IndentingNewLine]", "\"\<\>\"", ",", 
   RowBox[{"Style", "[", 
    RowBox[{"\"\<Filament Orientation Angles\>\"", ",", "Bold"}], "]"}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{
       "\[Theta]2", ",", "regang", ",", 
        "\"\<\!\(\*SubscriptBox[\(\[Theta]\), \(2\)]\)/\[Pi]\>\""}], "}"}], 
      ",", "0.5", ",", "1", ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{
       "\[Theta]3", ",", "regang", ",", 
        "\"\<\!\(\*SubscriptBox[\(\[Theta]\), \(3\)]\)/\[Pi]\>\""}], "}"}], 
      ",", "0.5", ",", "1", ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{"\[Phi]3", ",", 
        RowBox[{"4", "/", "3"}], ",", 
        "\"\<\!\(\*SubscriptBox[\(\[Phi]\), \(3\)]\)/\[Pi]\>\""}], "}"}], ",",
       "0", ",", "2", ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{
       "\[Theta]4", ",", "regang", ",", 
        "\"\<\!\(\*SubscriptBox[\(\[Theta]\), \(4\)]\)/\[Pi]\>\""}], "}"}], 
      ",", "0.5", ",", "1", ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{"\[Phi]4", ",", 
        RowBox[{"2", "/", "3"}], ",", 
        "\"\<\!\(\*SubscriptBox[\(\[Phi]\), \(4\)]\)/\[Pi]\>\""}], "}"}], ",",
       "0", ",", "2", ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   "\[IndentingNewLine]", "\"\<\>\"", ",", 
   RowBox[{"Style", "[", 
    RowBox[{"\"\<Collapse Progress\>\"", ",", "Bold"}], "]"}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"{", 
    RowBox[{
     RowBox[{"{", 
      RowBox[{"interptype", ",", "1", ",", "\"\<Interp Type\>\""}], "}"}], 
     ",", 
     RowBox[{"{", 
      RowBox[{
       RowBox[{"0", "\[Rule]", "\"\<Rotation+Inversion\>\""}], ",", 
       RowBox[{"1", "\[Rule]", "\"\<Along Line\>\""}]}], "}"}], ",", 
     RowBox[{"ControlType", "\[Rule]", "RadioButtonBar"}]}], "}"}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{"progress", ",", "0", ",", "\"\<Progress\>\""}], "}"}], ",", 
      "0", ",", "1", ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   "\[IndentingNewLine]", "\"\<\>\"", ",", 
   RowBox[{"Style", "[", 
    RowBox[{"\"\<Rendering Opacities\>\"", ",", "Bold"}], "]"}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{"WallOpacity", ",", "0.1", ",", "\"\<Walls\>\""}], "}"}], ",", 
      "0", ",", "1", ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{"FilamentOpacity", ",", "0.1", ",", "\"\<Filaments\>\""}], 
       "}"}], ",", "0", ",", "1", ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   "\[IndentingNewLine]", 
   RowBox[{"Control", "@", 
    RowBox[{"{", 
     RowBox[{
      RowBox[{"{", 
       RowBox[{"NodeOpacity", ",", "0.5", ",", "\"\<Node\>\""}], "}"}], ",", 
      "0", ",", "1", ",", 
      RowBox[{"Appearance", "\[Rule]", "\"\<Labeled\>\""}]}], "}"}]}], ",", 
   RowBox[{"SaveDefinitions", "\[Rule]", "True"}]}], "]"}]], "Input", \
"PluginEmbeddedContent",
 CellOpen->False],

Cell[BoxData[
 TagBox[
  StyleBox[
   DynamicModuleBox[{$CellContext`FilamentOpacity$$ = 
    0.1, $CellContext`interptype$$ = 1, $CellContext`NodeOpacity$$ = 
    0.5, $CellContext`progress$$ = 0, $CellContext`WallOpacity$$ = 
    0.1, $CellContext`\[Alpha]1$$ = Rational[1, 3], $CellContext`\[Alpha]2$$ =
     Rational[1, 3], $CellContext`\[Alpha]3$$ = Rational[
    1, 3], $CellContext`\[Theta]2$$ = 
    0.6081734479693928, $CellContext`\[Theta]3$$ = 
    0.6081734479693928, $CellContext`\[Theta]4$$ = 
    0.6081734479693928, $CellContext`\[Phi]3$$ = Rational[
    4, 3], $CellContext`\[Phi]4$$ = Rational[2, 3], Typeset`show$$ = True, 
    Typeset`bookmarkList$$ = {}, Typeset`bookmarkMode$$ = "Menu", 
    Typeset`animator$$, Typeset`animvar$$ = 1, Typeset`name$$ = 
    "\"untitled\"", Typeset`specs$$ = {{
      Hold[
       Style["Tetrahedral Collapse Model v.0.2.", Bold]], 
      Manipulate`Dump`ThisIsNotAControl}, {
      Hold["To go from the initial to final state,"], 
      Manipulate`Dump`ThisIsNotAControl}, {
      Hold["slide 'Progress' right to 1."], 
      Manipulate`Dump`ThisIsNotAControl}, {
      Hold["The red arrow shows the axis of rotation."], 
      Manipulate`Dump`ThisIsNotAControl}, {
      Hold["Initial guesses are fixed;"], Manipulate`Dump`ThisIsNotAControl}, {
      Hold["some combinations of parameters will not give a"], 
      Manipulate`Dump`ThisIsNotAControl}, {
      Hold["valid solution without tweaking the guess."], 
      Manipulate`Dump`ThisIsNotAControl}, {
      Hold[""], Manipulate`Dump`ThisIsNotAControl}, {
      Hold[
       Style["Filament Rotation Angles", Bold]], 
      Manipulate`Dump`ThisIsNotAControl}, {{
       Hold[$CellContext`\[Alpha]1$$], 
       Rational[1, 3], "\!\(\*SubscriptBox[\(\[Alpha]\), \(1\)]\)/\[Pi]"}, 0, 
      
      Rational[1, 2]}, {{
       Hold[$CellContext`\[Alpha]2$$], 
       Rational[1, 3], "\!\(\*SubscriptBox[\(\[Alpha]\), \(2\)]\)/\[Pi]"}, 0, 
      
      Rational[1, 2]}, {{
       Hold[$CellContext`\[Alpha]3$$], 
       Rational[1, 3], "\!\(\*SubscriptBox[\(\[Alpha]\), \(3\)]\)/\[Pi]"}, 0, 
      
      Rational[1, 2]}, {
      Hold[""], Manipulate`Dump`ThisIsNotAControl}, {
      Hold[
       Style["Filament Orientation Angles", Bold]], 
      Manipulate`Dump`ThisIsNotAControl}, {{
       Hold[$CellContext`\[Theta]2$$], 0.6081734479693928, 
       "\!\(\*SubscriptBox[\(\[Theta]\), \(2\)]\)/\[Pi]"}, 0.5, 1}, {{
       Hold[$CellContext`\[Theta]3$$], 0.6081734479693928, 
       "\!\(\*SubscriptBox[\(\[Theta]\), \(3\)]\)/\[Pi]"}, 0.5, 1}, {{
       Hold[$CellContext`\[Phi]3$$], 
       Rational[4, 3], "\!\(\*SubscriptBox[\(\[Phi]\), \(3\)]\)/\[Pi]"}, 0, 
      2}, {{
       Hold[$CellContext`\[Theta]4$$], 0.6081734479693928, 
       "\!\(\*SubscriptBox[\(\[Theta]\), \(4\)]\)/\[Pi]"}, 0.5, 1}, {{
       Hold[$CellContext`\[Phi]4$$], 
       Rational[2, 3], "\!\(\*SubscriptBox[\(\[Phi]\), \(4\)]\)/\[Pi]"}, 0, 
      2}, {
      Hold[""], Manipulate`Dump`ThisIsNotAControl}, {
      Hold[
       Style["Collapse Progress", Bold]], 
      Manipulate`Dump`ThisIsNotAControl}, {{
       Hold[$CellContext`interptype$$], 1, "Interp Type"}, {
      0 -> "Rotation+Inversion", 1 -> "Along Line"}}, {{
       Hold[$CellContext`progress$$], 0, "Progress"}, 0, 1}, {
      Hold[""], Manipulate`Dump`ThisIsNotAControl}, {
      Hold[
       Style["Rendering Opacities", Bold]], 
      Manipulate`Dump`ThisIsNotAControl}, {{
       Hold[$CellContext`WallOpacity$$], 0.1, "Walls"}, 0, 1}, {{
       Hold[$CellContext`FilamentOpacity$$], 0.1, "Filaments"}, 0, 1}, {{
       Hold[$CellContext`NodeOpacity$$], 0.5, "Node"}, 0, 1}}, 
    Typeset`size$$ = {641., {340., 342.}}, Typeset`update$$ = 0, 
    Typeset`initDone$$, Typeset`skipInitDone$$ = 
    False, $CellContext`\[Alpha]1$31051$$ = 
    0, $CellContext`\[Alpha]2$31052$$ = 0, $CellContext`\[Alpha]3$31053$$ = 
    0, $CellContext`\[Theta]2$31054$$ = 0, $CellContext`\[Theta]3$31055$$ = 
    0, $CellContext`\[Phi]3$31056$$ = 0, $CellContext`\[Theta]4$31057$$ = 
    0, $CellContext`\[Phi]4$31058$$ = 0, $CellContext`interptype$31059$$ = 
    False, $CellContext`progress$31060$$ = 
    0, $CellContext`WallOpacity$31061$$ = 0}, 
    DynamicBox[Manipulate`ManipulateBoxes[
     1, StandardForm, 
      "Variables" :> {$CellContext`FilamentOpacity$$ = 
        0.1, $CellContext`interptype$$ = 1, $CellContext`NodeOpacity$$ = 
        0.5, $CellContext`progress$$ = 0, $CellContext`WallOpacity$$ = 
        0.1, $CellContext`\[Alpha]1$$ = 
        Rational[1, 3], $CellContext`\[Alpha]2$$ = 
        Rational[1, 3], $CellContext`\[Alpha]3$$ = 
        Rational[1, 3], $CellContext`\[Theta]2$$ = 
        0.6081734479693928, $CellContext`\[Theta]3$$ = 
        0.6081734479693928, $CellContext`\[Theta]4$$ = 
        0.6081734479693928, $CellContext`\[Phi]3$$ = 
        Rational[4, 3], $CellContext`\[Phi]4$$ = Rational[2, 3]}, 
      "ControllerVariables" :> {
        Hold[$CellContext`\[Alpha]1$$, $CellContext`\[Alpha]1$31051$$, 0], 
        Hold[$CellContext`\[Alpha]2$$, $CellContext`\[Alpha]2$31052$$, 0], 
        Hold[$CellContext`\[Alpha]3$$, $CellContext`\[Alpha]3$31053$$, 0], 
        Hold[$CellContext`\[Theta]2$$, $CellContext`\[Theta]2$31054$$, 0], 
        Hold[$CellContext`\[Theta]3$$, $CellContext`\[Theta]3$31055$$, 0], 
        Hold[$CellContext`\[Phi]3$$, $CellContext`\[Phi]3$31056$$, 0], 
        Hold[$CellContext`\[Theta]4$$, $CellContext`\[Theta]4$31057$$, 0], 
        Hold[$CellContext`\[Phi]4$$, $CellContext`\[Phi]4$31058$$, 0], 
        Hold[$CellContext`interptype$$, $CellContext`interptype$31059$$, 
         False], 
        Hold[$CellContext`progress$$, $CellContext`progress$31060$$, 0], 
        Hold[$CellContext`WallOpacity$$, $CellContext`WallOpacity$31061$$, 
         0]}, "OtherVariables" :> {
       Typeset`show$$, Typeset`bookmarkList$$, Typeset`bookmarkMode$$, 
        Typeset`animator$$, Typeset`animvar$$, Typeset`name$$, 
        Typeset`specs$$, Typeset`size$$, Typeset`update$$, Typeset`initDone$$,
         Typeset`skipInitDone$$}, "Body" :> Quiet[
        $CellContext`ShowTet[
        Pi $CellContext`\[Alpha]1$$, Pi $CellContext`\[Alpha]2$$, 
         Pi $CellContext`\[Alpha]3$$, {
          Sin[$CellContext`\[Theta]2$$ Pi], 0, 
          Cos[$CellContext`\[Theta]2$$ Pi]}, {
         Sin[$CellContext`\[Theta]3$$ Pi] Cos[$CellContext`\[Phi]3$$ Pi], 
          Sin[$CellContext`\[Theta]3$$ Pi] Sin[$CellContext`\[Phi]3$$ Pi], 
          Cos[$CellContext`\[Theta]3$$ Pi]}, {
         Sin[$CellContext`\[Theta]4$$ Pi] Cos[$CellContext`\[Phi]4$$ Pi], 
          Sin[$CellContext`\[Theta]4$$ Pi] Sin[$CellContext`\[Phi]4$$ Pi], 
          Cos[$CellContext`\[Theta]4$$ Pi]}, 
         Hold[$CellContext`R = 
           RotationTransform[$CellContext`rotangle $CellContext`progress$$, \
$CellContext`rotvect]; {$CellContext`gi1, $CellContext`gi2, $CellContext`gi3} = 
           If[$CellContext`interptype$$ == 
             0, {(1 - 
               2 $CellContext`progress$$) $CellContext`R[$CellContext`g1], (1 - 
               2 $CellContext`progress$$) $CellContext`R[$CellContext`g2], (1 - 
               2 $CellContext`progress$$) $CellContext`R[$CellContext`g3]}, {(
                1 - $CellContext`progress$$) $CellContext`g1 + \
$CellContext`progress$$ $CellContext`ge1, (
                1 - $CellContext`progress$$) $CellContext`g2 + \
$CellContext`progress$$ $CellContext`ge2, (
                1 - $CellContext`progress$$) $CellContext`g3 + \
$CellContext`progress$$ $CellContext`ge3}]; $CellContext`gi4 = \
$CellContext`g4; If[$CellContext`finalcheck < 10^(-10), 
            Graphics3D[{{LightYellow, 
               Opacity[$CellContext`NodeOpacity$$], 
               EdgeForm[{Black, 
                 Opacity[$CellContext`NodeOpacity$$]}], 
               
               Tetrahedron[{$CellContext`gi1, $CellContext`gi2, \
$CellContext`gi3, $CellContext`gi4}]}, {Green, 
               Opacity[$CellContext`FilamentOpacity$$], 
               EdgeForm[{Black, 
                 Opacity[$CellContext`FilamentOpacity$$]}], 
               $CellContext`Filament[$CellContext`gi1, $CellContext`gi2, \
$CellContext`gi3, 4 $CellContext`f4], 
               $CellContext`Filament[$CellContext`gi2, $CellContext`gi3, \
$CellContext`gi4, 4 $CellContext`f1], 
               $CellContext`Filament[$CellContext`gi3, $CellContext`gi4, \
$CellContext`gi1, 4 $CellContext`f2], 
               $CellContext`Filament[$CellContext`gi4, $CellContext`gi1, \
$CellContext`gi2, 4 $CellContext`f3]}, {Blue, 
               Opacity[$CellContext`WallOpacity$$], 
               EdgeForm[{Black, 
                 Opacity[$CellContext`WallOpacity$$]}], 
               $CellContext`Wall[$CellContext`gi1, $CellContext`gi2, 
                4 $CellContext`f3, 4 $CellContext`f4], 
               $CellContext`Wall[$CellContext`gi1, $CellContext`gi3, 
                4 $CellContext`f2, 4 $CellContext`f4], 
               $CellContext`Wall[$CellContext`gi1, $CellContext`gi4, 
                4 $CellContext`f2, 4 $CellContext`f3], 
               $CellContext`Wall[$CellContext`gi2, $CellContext`gi3, 
                4 $CellContext`f1, 4 $CellContext`f4], 
               $CellContext`Wall[$CellContext`gi2, $CellContext`gi4, 
                4 $CellContext`f1, 4 $CellContext`f3], 
               $CellContext`Wall[$CellContext`gi3, $CellContext`gi4, 
                4 $CellContext`f1, 4 $CellContext`f2]}, {Black, 
               Text["f1", 3 $CellContext`f1], 
               Text["f2", 3 $CellContext`f2], 
               Text["f3", 3 $CellContext`f3], 
               Text["f4", 3 $CellContext`f4]}, {Blue, 
               Text["g1", $CellContext`gi1], 
               Text["g2", $CellContext`gi2], 
               Text["g3", $CellContext`gi3], 
               Text["g4", $CellContext`gi4]}, {Thick, Red, 
               Arrow[{$CellContext`gi4, 4 $CellContext`rotvect}]}}, ImageSize -> 
             Full], 
            Style["No solution found", Bold]]]]], "Specifications" :> {
        Style["Tetrahedral Collapse Model v.0.2.", Bold], 
        "To go from the initial to final state,", 
        "slide 'Progress' right to 1.", 
        "The red arrow shows the axis of rotation.", 
        "Initial guesses are fixed;", 
        "some combinations of parameters will not give a", 
        "valid solution without tweaking the guess.", "", 
        Style["Filament Rotation Angles", Bold], {{$CellContext`\[Alpha]1$$, 
          Rational[1, 3], "\!\(\*SubscriptBox[\(\[Alpha]\), \(1\)]\)/\[Pi]"}, 
         0, 
         Rational[1, 2], Appearance -> "Labeled"}, {{$CellContext`\[Alpha]2$$, 
          Rational[1, 3], "\!\(\*SubscriptBox[\(\[Alpha]\), \(2\)]\)/\[Pi]"}, 
         0, 
         Rational[1, 2], Appearance -> "Labeled"}, {{$CellContext`\[Alpha]3$$, 
          Rational[1, 3], "\!\(\*SubscriptBox[\(\[Alpha]\), \(3\)]\)/\[Pi]"}, 
         0, 
         Rational[1, 2], Appearance -> "Labeled"}, "", 
        Style[
        "Filament Orientation Angles", 
         Bold], {{$CellContext`\[Theta]2$$, 0.6081734479693928, 
          "\!\(\*SubscriptBox[\(\[Theta]\), \(2\)]\)/\[Pi]"}, 0.5, 1, 
         Appearance -> 
         "Labeled"}, {{$CellContext`\[Theta]3$$, 0.6081734479693928, 
          "\!\(\*SubscriptBox[\(\[Theta]\), \(3\)]\)/\[Pi]"}, 0.5, 1, 
         Appearance -> "Labeled"}, {{$CellContext`\[Phi]3$$, 
          Rational[4, 3], "\!\(\*SubscriptBox[\(\[Phi]\), \(3\)]\)/\[Pi]"}, 0,
          2, Appearance -> 
         "Labeled"}, {{$CellContext`\[Theta]4$$, 0.6081734479693928, 
          "\!\(\*SubscriptBox[\(\[Theta]\), \(4\)]\)/\[Pi]"}, 0.5, 1, 
         Appearance -> "Labeled"}, {{$CellContext`\[Phi]4$$, 
          Rational[2, 3], "\!\(\*SubscriptBox[\(\[Phi]\), \(4\)]\)/\[Pi]"}, 0,
          2, Appearance -> "Labeled"}, "", 
        Style[
        "Collapse Progress", 
         Bold], {{$CellContext`interptype$$, 1, "Interp Type"}, {
         0 -> "Rotation+Inversion", 1 -> "Along Line"}, ControlType -> 
         RadioButtonBar}, {{$CellContext`progress$$, 0, "Progress"}, 0, 1, 
         Appearance -> "Labeled"}, "", 
        Style[
        "Rendering Opacities", 
         Bold], {{$CellContext`WallOpacity$$, 0.1, "Walls"}, 0, 1, Appearance -> 
         "Labeled"}, {{$CellContext`FilamentOpacity$$, 0.1, "Filaments"}, 0, 
         1, Appearance -> 
         "Labeled"}, {{$CellContext`NodeOpacity$$, 0.5, "Node"}, 0, 1, 
         Appearance -> "Labeled"}}, "Options" :> {}, "DefaultOptions" :> {}],
     ImageSizeCache->{918., {489., 494.}},
     SingleEvaluation->True],
    Deinitialization:>None,
    DynamicModuleValues:>{},
    Initialization:>({$CellContext`ShowTet[
         Pattern[$CellContext`a1, 
          Blank[]], 
         Pattern[$CellContext`a2, 
          Blank[]], 
         Pattern[$CellContext`a3, 
          Blank[]], 
         Pattern[$CellContext`f2unnorm, 
          Blank[]], 
         Pattern[$CellContext`f3unnorm, 
          Blank[]], 
         Pattern[$CellContext`f4unnorm, 
          Blank[]], 
         Pattern[$CellContext`outputstring, 
          Blank[]]] := ReleaseHold[
         Module[{$CellContext`go1, $CellContext`go2, $CellContext`go3, \
$CellContext`go4}, $CellContext`f1 = {0, 0, 
            1}; $CellContext`f2 = $CellContext`f2unnorm/
            Norm[$CellContext`f2unnorm]; $CellContext`f3 = \
$CellContext`f3unnorm/
            Norm[$CellContext`f3unnorm]; $CellContext`f4 = \
$CellContext`f4unnorm/
            Norm[$CellContext`f4unnorm]; {$CellContext`go1, $CellContext`go2, \
$CellContext`go3, $CellContext`go4} = $CellContext`solveit[$CellContext`a1, \
$CellContext`a2, $CellContext`a3, $CellContext`f2unnorm, \
$CellContext`f3unnorm, $CellContext`f4unnorm, 
             False]; {$CellContext`ge1, $CellContext`ge2, $CellContext`ge3, \
$CellContext`ge4} = $CellContext`solveit[-$CellContext`a1, -$CellContext`a2, \
-$CellContext`a3, $CellContext`f2unnorm, $CellContext`f3unnorm, \
$CellContext`f4unnorm, True]; $CellContext`a4 = $CellContext`Phi[
             $CellContext`pp[$CellContext`go2 - $CellContext`go1, \
$CellContext`f4], 
             $CellContext`pp[$CellContext`f3, $CellContext`f4]]; \
$CellContext`ae4 = $CellContext`Phi[
             $CellContext`pp[$CellContext`ge2 - $CellContext`ge1, \
$CellContext`f4], 
             $CellContext`pp[$CellContext`f3, $CellContext`f4]]; \
$CellContext`\[CapitalOmega]1 = \
$CellContext`make2pi[$CellContext`sr[$CellContext`f2, $CellContext`f3, \
$CellContext`f4] + $CellContext`sr[$CellContext`f2, $CellContext`go4 - \
$CellContext`go1, $CellContext`go3 - $CellContext`go1] + \
$CellContext`sr[$CellContext`f3, $CellContext`go2 - $CellContext`go1, \
$CellContext`go4 - $CellContext`go1] + $CellContext`sr[$CellContext`f4, \
$CellContext`go2 - $CellContext`go1, $CellContext`go3 - $CellContext`go1]]; \
$CellContext`\[CapitalOmega]2 = \
$CellContext`make2pi[$CellContext`sr[$CellContext`f3, $CellContext`f4, \
$CellContext`f1] + $CellContext`sr[$CellContext`f3, $CellContext`go1 - \
$CellContext`go2, $CellContext`go4 - $CellContext`go2] + \
$CellContext`sr[$CellContext`f4, $CellContext`go3 - $CellContext`go2, \
$CellContext`go1 - $CellContext`go2] + $CellContext`sr[$CellContext`f1, \
$CellContext`go3 - $CellContext`go2, $CellContext`go4 - $CellContext`go2]]; \
$CellContext`\[CapitalOmega]3 = \
$CellContext`make2pi[$CellContext`sr[$CellContext`f4, $CellContext`f1, \
$CellContext`f2] + $CellContext`sr[$CellContext`f4, $CellContext`go2 - \
$CellContext`go3, $CellContext`go1 - $CellContext`go3] + \
$CellContext`sr[$CellContext`f1, $CellContext`go4 - $CellContext`go3, \
$CellContext`go2 - $CellContext`go3] + $CellContext`sr[$CellContext`f2, \
$CellContext`go4 - $CellContext`go3, $CellContext`go1 - $CellContext`go3]]; \
$CellContext`\[CapitalOmega]4 = \
$CellContext`make2pi[$CellContext`sr[$CellContext`f1, $CellContext`f2, \
$CellContext`f3] + $CellContext`sr[$CellContext`f1, $CellContext`go3 - \
$CellContext`go4, $CellContext`go2 - $CellContext`go4] + \
$CellContext`sr[$CellContext`f2, $CellContext`go1 - $CellContext`go4, \
$CellContext`go3 - $CellContext`go4] + $CellContext`sr[$CellContext`f3, \
$CellContext`go1 - $CellContext`go4, $CellContext`go2 - $CellContext`go4]]; \
$CellContext`a4cot = -
            ArcCot[Cot[$CellContext`a1] + Cot[$CellContext`a2] + 
              Cot[$CellContext`a3]]; $CellContext`a4cot = N[
             
             If[$CellContext`a4cot < 0, $CellContext`a4cot + 
              Pi, $CellContext`a4cot]]; $CellContext`g1 = $CellContext`go1; \
$CellContext`g2 = $CellContext`go2; $CellContext`g3 = $CellContext`go3; \
$CellContext`g4 = $CellContext`go4; $CellContext`M = Dot[
             
             Transpose[-{$CellContext`ge1, $CellContext`ge2, \
$CellContext`ge3}], 
             Inverse[
              
              Transpose[{$CellContext`go1, $CellContext`go2, \
$CellContext`go3}]]]; {$CellContext`q, $CellContext`w, $CellContext`v} = 
           SingularValueDecomposition[$CellContext`M]; $CellContext`rotangle = 
           ArcCos[(Tr[
                Dot[$CellContext`q, 
                 Transpose[$CellContext`v]]] - 1)/
             2]; $CellContext`rotvecteigen = Part[
             Re[
              Part[
               Eigenvectors[$CellContext`M], 
               FirstPosition[
                Eigenvalues[$CellContext`M], 
                Condition[
                 Pattern[$CellContext`n, 
                  Blank[]], Re[$CellContext`n] == $CellContext`n]]]], 
             1]; {$CellContext`q, $CellContext`w, $CellContext`v} = 
           SingularValueDecomposition[$CellContext`M]; $CellContext`rotangle = 
           ArcCos[(Tr[$CellContext`M] - 1)/2]; $CellContext`rotanglesvd = 
           ArcCos[(Tr[
                Dot[$CellContext`q, 
                 Transpose[$CellContext`v]]] - 1)/2]; $CellContext`rotvect = 
           If[$CellContext`rotangle > 
             0, {Part[$CellContext`M, 3, 2] - Part[$CellContext`M, 2, 3], 
               Part[$CellContext`M, 1, 3] - Part[$CellContext`M, 3, 1], 
               Part[$CellContext`M, 2, 1] - Part[$CellContext`M, 1, 2]}/(2 
             Sin[$CellContext`rotangle]), {0, 0, 
             0}]; $CellContext`area1 = $CellContext`area[$CellContext`g2, \
$CellContext`g3, $CellContext`g4, $CellContext`f1]; $CellContext`area2 = \
$CellContext`area[$CellContext`g3, $CellContext`g4, $CellContext`g1, \
$CellContext`f2]; $CellContext`area3 = $CellContext`area[$CellContext`g4, \
$CellContext`g1, $CellContext`g2, $CellContext`f3]; $CellContext`area4 = \
$CellContext`area[$CellContext`g1, $CellContext`g2, $CellContext`g3, \
$CellContext`f4]; $CellContext`totarea = $CellContext`area1 + \
$CellContext`area2 + $CellContext`area3 + $CellContext`area4; \
$CellContext`outputstring]], $CellContext`f1 = {0, 0, 1}, $CellContext`f2 = {
        0.9428090415820636, 
        0., -0.3333333333333334}, $CellContext`f3 = {-0.4714045207910317, \
-0.8164965809277259, -0.33333333333333337`}, $CellContext`f4 = \
{-0.4714045207910317, 
        0.8164965809277259, -0.33333333333333337`}, $CellContext`solveit[
         Pattern[$CellContext`a1, 
          Blank[]], 
         Pattern[$CellContext`a2, 
          Blank[]], 
         Pattern[$CellContext`a3, 
          Blank[]], 
         Pattern[$CellContext`f2unnorm, 
          Blank[]], 
         Pattern[$CellContext`f3unnorm, 
          Blank[]], 
         Pattern[$CellContext`f4unnorm, 
          Blank[]], 
         Pattern[$CellContext`folded, 
          Blank[]]] := 
       Module[{$CellContext`f1, $CellContext`f2, $CellContext`f3, \
$CellContext`f4, $CellContext`gi1, $CellContext`gi2, $CellContext`gi3, \
$CellContext`gi4, $CellContext`g1, $CellContext`g2, $CellContext`g3, \
$CellContext`g4, $CellContext`out1, $CellContext`g11, $CellContext`g12, \
$CellContext`g13, $CellContext`g23, $CellContext`g33}, $CellContext`f1 = {0, 
           0, 1}; $CellContext`f2 = $CellContext`f2unnorm/
           Norm[$CellContext`f2unnorm]; $CellContext`f3 = \
$CellContext`f3unnorm/
           Norm[$CellContext`f3unnorm]; $CellContext`f4 = \
$CellContext`f4unnorm/
           Norm[$CellContext`f4unnorm]; $CellContext`gi1 = {$CellContext`g11, \
$CellContext`g12, $CellContext`g13}; $CellContext`g2p1 = \
$CellContext`SecondProj[
           1, $CellContext`a1, $CellContext`f1, $CellContext`f2, \
$CellContext`f3, $CellContext`f4]; $CellContext`gi2 := {
            Part[$CellContext`g2p1, 1], 
            Part[$CellContext`g2p1, 2], $CellContext`g23}; $CellContext`gi3 := {
            Cos[$CellContext`a1], 
            Sin[$CellContext`a1], $CellContext`g33}; $CellContext`gi4 = {0, 0,
            0}; {$CellContext`g11guess, $CellContext`g12guess, \
$CellContext`g13guess, $CellContext`g23guess, $CellContext`g33guess} = 
          If[$CellContext`folded, -{0, 0.9, -0.53, 0.18, 0.354}, {
            0, 0.9, -0.53, 0.18, 0.354}]; $CellContext`out1 = 
          ReplaceAll[{$CellContext`g11, $CellContext`g12, $CellContext`g13, \
$CellContext`g23, $CellContext`g33}, 
            
            FindRoot[{$CellContext`ppd[$CellContext`f1, $CellContext`gi4 - \
$CellContext`gi3, $CellContext`f2] == 
              Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f3, \
$CellContext`gi1 - $CellContext`gi4, $CellContext`f2] == 
              Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f4, \
$CellContext`gi3 - $CellContext`gi1, $CellContext`f2] == 
              Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f2, \
$CellContext`gi4 - $CellContext`gi1, $CellContext`f3] == 
              Cos[$CellContext`a3], $CellContext`ppd[$CellContext`f4, \
$CellContext`gi1 - $CellContext`gi2, $CellContext`f3] == 
              Cos[$CellContext`a3]}, {{$CellContext`g11, \
$CellContext`g11guess}, {$CellContext`g12, $CellContext`g12guess}, \
{$CellContext`g13, $CellContext`g13guess}, {$CellContext`g23, \
$CellContext`g23guess}, {$CellContext`g33, $CellContext`g33guess}}]]; \
$CellContext`out1 = 
          If[$CellContext`check3d[$CellContext`out1, $CellContext`gi2, \
$CellContext`gi3, $CellContext`f1, $CellContext`f2, $CellContext`f3, \
$CellContext`f4, $CellContext`a1, $CellContext`a2, $CellContext`a3] < 
            10^(-10), $CellContext`out1, 
            
            ReplaceAll[{$CellContext`g11, $CellContext`g12, $CellContext`g13, \
$CellContext`g23, $CellContext`g33}, 
             
             FindRoot[{$CellContext`ppd[$CellContext`f1, $CellContext`gi4 - \
$CellContext`gi3, $CellContext`f2] == 
               Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f3, \
$CellContext`gi1 - $CellContext`gi4, $CellContext`f2] == 
               Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f4, \
$CellContext`gi3 - $CellContext`gi1, $CellContext`f2] == 
               Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f2, \
$CellContext`gi4 - $CellContext`gi1, $CellContext`f3] == 
               Cos[$CellContext`a3], $CellContext`ppd[$CellContext`f1, \
$CellContext`gi2 - $CellContext`gi4, $CellContext`f3] == 
               Cos[$CellContext`a3]}, {{$CellContext`g11, \
$CellContext`g11guess}, {$CellContext`g12, $CellContext`g12guess}, \
{$CellContext`g13, $CellContext`g13guess}, {$CellContext`g23, \
$CellContext`g23guess}, {$CellContext`g33, $CellContext`g33guess}}]]]; \
$CellContext`out1 = 
          If[$CellContext`check3d[$CellContext`out1, $CellContext`gi2, \
$CellContext`gi3, $CellContext`f1, $CellContext`f2, $CellContext`f3, \
$CellContext`f4, $CellContext`a1, $CellContext`a2, $CellContext`a3] < 
            10^(-10), $CellContext`out1, 
            
            ReplaceAll[{$CellContext`g11, $CellContext`g12, $CellContext`g13, \
$CellContext`g23, $CellContext`g33}, 
             
             FindRoot[{$CellContext`ppd[$CellContext`f1, $CellContext`gi4 - \
$CellContext`gi3, $CellContext`f2] == 
               Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f3, \
$CellContext`gi1 - $CellContext`gi4, $CellContext`f2] == 
               Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f4, \
$CellContext`gi3 - $CellContext`gi1, $CellContext`f2] == 
               Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f1, \
$CellContext`gi2 - $CellContext`gi4, $CellContext`f3] == 
               Cos[$CellContext`a3], $CellContext`ppd[$CellContext`f4, \
$CellContext`gi1 - $CellContext`gi2, $CellContext`f3] == 
               Cos[$CellContext`a3]}, {{$CellContext`g11, \
$CellContext`g11guess}, {$CellContext`g12, $CellContext`g12guess}, \
{$CellContext`g13, $CellContext`g13guess}, {$CellContext`g23, \
$CellContext`g23guess}, {$CellContext`g33, $CellContext`g33guess}}]]]; \
$CellContext`finalcheck = $CellContext`check3d[$CellContext`out1, \
$CellContext`gi2, $CellContext`gi3, $CellContext`f1, $CellContext`f2, \
$CellContext`f3, $CellContext`f4, $CellContext`a1, $CellContext`a2, \
$CellContext`a3]; $CellContext`g1 = {
            Part[$CellContext`out1, 1], 
            Part[$CellContext`out1, 2], 
            Part[$CellContext`out1, 3]}; $CellContext`g2 = {
            N[
             Part[$CellContext`gi2, 1]], 
            N[
             Part[$CellContext`gi2, 2]], 
            Part[$CellContext`out1, 4]}; $CellContext`g3 = {
            N[
             Part[$CellContext`gi3, 1]], 
            N[
             Part[$CellContext`gi3, 2]], 
            
            Part[$CellContext`out1, 
             5]}; $CellContext`g4 = $CellContext`gi4; {$CellContext`g1, \
$CellContext`g2, $CellContext`g3, $CellContext`g4}], $CellContext`gi1 = \
{-0.5, -0.8660254037844386, 0.7071067811865472}, $CellContext`gi2 = {
        0.9999999999999996, 2.4492935982947054`*^-16, 
        0.7071067811865478}, $CellContext`gi3 = {
        0.5, -0.8660254037844386, -0.7071067811865476}, $CellContext`gi4 = {0,
         0, 0}, $CellContext`g1 = {-0.9999999999999997, 
        1.7844257811349133`*^-17, -0.7071067811865474}, $CellContext`g2 = \
{-0.4999999999999994, 0.8660254037844385, 
        0.7071067811865474}, $CellContext`g3 = {0.5, 
        0.8660254037844386, -0.7071067811865475}, $CellContext`g4 = {0, 0, 
        0}, $CellContext`g2p1 = {0.9999999999999996, 
        2.4492935982947054`*^-16}, $CellContext`SecondProj[
         Pattern[$CellContext`s34p1, 
          Blank[]], 
         Pattern[$CellContext`a1, 
          Blank[]], 
         Pattern[$CellContext`f1, 
          Blank[]], 
         Pattern[$CellContext`f2, 
          Blank[]], 
         Pattern[$CellContext`f3, 
          Blank[]], 
         Pattern[$CellContext`f4, 
          Blank[]]] := $CellContext`s34p1 (Sin[
           $CellContext`PhiP[$CellContext`f2, $CellContext`f4, \
$CellContext`f1]]/Sin[
         2 Pi - $CellContext`PhiP[$CellContext`f2, $CellContext`f4, \
$CellContext`f1] - $CellContext`PhiP[$CellContext`f2, $CellContext`f3, \
$CellContext`f1]]) {
          
          Cos[-$CellContext`PhiP[$CellContext`f2, $CellContext`f3, \
$CellContext`f1] - Pi + $CellContext`a1], 
          
          Sin[-$CellContext`PhiP[$CellContext`f2, $CellContext`f3, \
$CellContext`f1] - Pi + $CellContext`a1]}, $CellContext`PhiP[
         Pattern[$CellContext`f1, 
          Blank[]], 
         Pattern[$CellContext`f2, 
          Blank[]], 
         Pattern[$CellContext`p, 
          Blank[]]] := $CellContext`Phi[
         $CellContext`pp[$CellContext`f1, $CellContext`p], 
         $CellContext`pp[$CellContext`f2, $CellContext`p]], $CellContext`p = 
       2.598076211353315, $CellContext`Phi[
         Pattern[$CellContext`f1, 
          Blank[]], 
         Pattern[$CellContext`f2, 
          Blank[]]] := 
       ArcCos[Dot[$CellContext`f1, $CellContext`f2]/(Norm[$CellContext`f1] 
         Norm[$CellContext`f2])], $CellContext`pp[
         Pattern[$CellContext`a, 
          Blank[]], 
         Pattern[$CellContext`f, 
          Blank[]]] := $CellContext`a - $CellContext`f 
        Dot[$CellContext`f, $CellContext`a], $CellContext`g11guess = 
       0, $CellContext`g12guess = -0.9, $CellContext`g13guess = 
       0.53, $CellContext`g23guess = -0.18, $CellContext`g33guess = -0.354, \
$CellContext`ppd[
         Pattern[$CellContext`a, 
          Blank[]], 
         Pattern[$CellContext`b, 
          Blank[]], 
         Pattern[$CellContext`f, 
          Blank[]]] := $CellContext`ndot[
         $CellContext`pp[$CellContext`a, $CellContext`f], 
         $CellContext`pp[$CellContext`b, $CellContext`f]], $CellContext`ndot[
         Pattern[$CellContext`x, 
          Blank[]], 
         Pattern[$CellContext`y, 
          Blank[]]] := 
       Dot[$CellContext`x, $CellContext`y]/(Norm[$CellContext`x] 
        Norm[$CellContext`y]), $CellContext`check3d[
         Pattern[$CellContext`out, 
          Blank[]], 
         Pattern[$CellContext`gi2, 
          Blank[]], 
         Pattern[$CellContext`gi3, 
          Blank[]], 
         Pattern[$CellContext`f1, 
          Blank[]], 
         Pattern[$CellContext`f2, 
          Blank[]], 
         Pattern[$CellContext`f3, 
          Blank[]], 
         Pattern[$CellContext`f4, 
          Blank[]], 
         Pattern[$CellContext`a1, 
          Blank[]], 
         Pattern[$CellContext`a2, 
          Blank[]], 
         Pattern[$CellContext`a3, 
          Blank[]]] := 
       Module[{$CellContext`g1, $CellContext`g2, $CellContext`g3, \
$CellContext`g4, $CellContext`a4}, $CellContext`g1 = {
            Part[$CellContext`out, 1], 
            Part[$CellContext`out, 2], 
            Part[$CellContext`out, 3]}; $CellContext`g2 = {
            N[
             Part[$CellContext`gi2, 1]], 
            N[
             Part[$CellContext`gi2, 2]], 
            Part[$CellContext`out, 4]}; $CellContext`g3 = {
            N[
             Part[$CellContext`gi3, 1]], 
            N[
             Part[$CellContext`gi3, 2]], 
            Part[$CellContext`out, 5]}; $CellContext`g4 = {0, 0, 
           0}; $CellContext`a4 = $CellContext`Phi[
            $CellContext`pp[$CellContext`g2 - $CellContext`g1, \
$CellContext`f4], 
            $CellContext`pp[$CellContext`f3, $CellContext`f4]]; 
         Max[{$CellContext`ppd[$CellContext`f1, $CellContext`g4 - \
$CellContext`g3, $CellContext`f2] - 
             Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f3, \
$CellContext`g1 - $CellContext`g4, $CellContext`f2] - 
             Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f4, \
$CellContext`g3 - $CellContext`g1, $CellContext`f2] - 
             Cos[$CellContext`a2], $CellContext`ppd[$CellContext`f2, \
$CellContext`g4 - $CellContext`g1, $CellContext`f3] - 
             Cos[$CellContext`a3], $CellContext`ppd[$CellContext`f4, \
$CellContext`g1 - $CellContext`g2, $CellContext`f3] - 
             Cos[$CellContext`a3], $CellContext`ppd[$CellContext`f1, \
$CellContext`g2 - $CellContext`g4, $CellContext`f3] - 
             Cos[$CellContext`a3], $CellContext`ppd[$CellContext`f1, \
$CellContext`g3 - $CellContext`g2, $CellContext`f4] - 
             Cos[$CellContext`a4], $CellContext`ppd[$CellContext`f2, \
$CellContext`g1 - $CellContext`g3, $CellContext`f4] - 
             Cos[$CellContext`a4], $CellContext`ppd[$CellContext`f3, \
$CellContext`g2 - $CellContext`g1, $CellContext`f4] - 
             Cos[$CellContext`a4]}^2]], $CellContext`a4 = 
       2.617993877991495, $CellContext`finalcheck = 
       3.0814879110195774`*^-31, $CellContext`ge1 = {-0.5, \
-0.8660254037844386, 0.7071067811865472}, $CellContext`ge2 = {
        0.9999999999999996, 2.4492935982947054`*^-16, 
        0.7071067811865478}, $CellContext`ge3 = {
        0.5, -0.8660254037844386, -0.7071067811865476}, $CellContext`ge4 = {0,
         0, 0}, $CellContext`ae4 = 
       2.6179938779914944`, $CellContext`\[CapitalOmega]1 = 
       1.9999999999999996`, $CellContext`make2pi[
         Pattern[$CellContext`x, 
          Blank[]]] = 
       If[$CellContext`x < Pi, $CellContext`x/Pi + 2, $CellContext`x/
         Pi], $CellContext`sr[
         Pattern[$CellContext`a, 
          Blank[]], 
         Pattern[$CellContext`b, 
          Blank[]], 
         Pattern[$CellContext`c, 
          Blank[]]] := 
       If[Norm[$CellContext`a] Norm[$CellContext`b] Norm[$CellContext`c] + 
          Dot[$CellContext`a, $CellContext`b] Norm[$CellContext`c] + 
          Dot[$CellContext`a, $CellContext`c] Norm[$CellContext`b] + 
          Dot[$CellContext`b, $CellContext`c] Norm[$CellContext`a] == 0, Pi, 
         2 ArcTan[Abs[
             Dot[$CellContext`a, 
              Cross[$CellContext`b, $CellContext`c]]]/(
           Norm[$CellContext`a] Norm[$CellContext`b] Norm[$CellContext`c] + 
           Dot[$CellContext`a, $CellContext`b] Norm[$CellContext`c] + 
           Dot[$CellContext`a, $CellContext`c] Norm[$CellContext`b] + 
           Dot[$CellContext`b, $CellContext`c] 
            Norm[$CellContext`a])]], $CellContext`\[CapitalOmega]2 = 
       2.0000000000000004`, $CellContext`\[CapitalOmega]3 = 
       2., $CellContext`\[CapitalOmega]4 = 2., $CellContext`a4cot = 
       2.6179938779914944`, $CellContext`M = {{-0.16666666666666682`, \
-0.8660254037844384, -0.4714045207910316}, {-0.2886751345948129, 
        0.49999999999999983`, -0.816496580927726}, {
        0.9428090415820637, -4.440892098500626*^-16, -0.33333333333333376`}}, \
$CellContext`q = {{0., 0., 1.}, {0.6000000000000001, -0.8, 0.}, {0.8, 0.6, 
        0.}}, $CellContext`w = {{1.0000000000000002`, 0., 0.}, {0., 
        0.9999999999999999, 0.}, {0., 0., 
        0.9999999999999998}}, $CellContext`v = {{0.5810421525087629, 
        0.796625532625088, -0.16666666666666674`}, {
        0.2999999999999998, -0.40000000000000024`, -0.8660254037844385}, \
{-0.7565646152233022, 
        0.4531972647421809, -0.4714045207910317}}, $CellContext`rotangle = 
       2.0943951023931957`, $CellContext`rotvecteigen = {-0.4714045207910315, 
        0.8164965809277261, -0.3333333333333333}, $CellContext`rotanglesvd = 
       2.0943951023931957`, $CellContext`rotvect = {
        0.4714045207910315, -0.8164965809277264, 
        0.3333333333333332}, $CellContext`area1 = 
       0.4330127018922192, $CellContext`area[
         Pattern[$CellContext`g1, 
          Blank[]], 
         Pattern[$CellContext`g2, 
          Blank[]], 
         Pattern[$CellContext`g3, 
          Blank[]], 
         Pattern[$CellContext`f, 
          Blank[]]] := 
       Module[{$CellContext`s12, $CellContext`s32, $CellContext`s31}, \
$CellContext`s12 = Norm[
            $CellContext`pp[$CellContext`g2 - $CellContext`g1, \
$CellContext`f]]; $CellContext`s32 = Norm[
            $CellContext`pp[$CellContext`g3 - $CellContext`g2, \
$CellContext`f]]; $CellContext`s31 = Norm[
            $CellContext`pp[$CellContext`g3 - $CellContext`g1, \
$CellContext`f]]; $CellContext`p = ($CellContext`s12 + $CellContext`s32 + \
$CellContext`s31)/2; 
         Sqrt[$CellContext`p ($CellContext`p - $CellContext`s12) \
($CellContext`p - $CellContext`s32) ($CellContext`p - $CellContext`s31)]], \
$CellContext`area2 = 0.43301270189221924`, $CellContext`area3 = 
       0.43301270189221897`, $CellContext`area4 = 
       1.299038105676657, $CellContext`totarea = 
       2.5980762113533142`, $CellContext`R = 
       TransformationFunction[{{-0.1666666666666671, -0.8660254037844385, \
-0.471404520791032, 0.}, {-0.2886751345948131, 
         0.5000000000000007, -0.8164965809277258, 0.}, {
         0.9428090415820635, -1.6653345369377348`*^-16, -0.3333333333333338, 
         0.}, {0., 0., 0., 1.}}], $CellContext`Filament[
         Pattern[$CellContext`a, 
          Blank[]], 
         Pattern[$CellContext`b, 
          Blank[]], 
         Pattern[$CellContext`c, 
          Blank[]], 
         Pattern[$CellContext`f, 
          Blank[]]] := 
       Polygon[{{$CellContext`a, $CellContext`a + $CellContext`f, \
$CellContext`b + $CellContext`f, $CellContext`b}, {$CellContext`b, \
$CellContext`b + $CellContext`f, $CellContext`c + $CellContext`f, \
$CellContext`c}, {$CellContext`a, $CellContext`a + $CellContext`f, \
$CellContext`c + $CellContext`f, $CellContext`c}}], $CellContext`Wall[
         Pattern[$CellContext`a, 
          Blank[]], 
         Pattern[$CellContext`b, 
          Blank[]], 
         Pattern[$CellContext`fi1, 
          Blank[]], 
         Pattern[$CellContext`fi2, 
          Blank[]]] := 
       Polygon[{{$CellContext`a, $CellContext`a + $CellContext`fi1, \
$CellContext`a + $CellContext`fi2}, {$CellContext`b, $CellContext`b + \
$CellContext`fi1, $CellContext`b + $CellContext`fi2}}]}; 
     Typeset`initDone$$ = True),
    SynchronousInitialization->True,
    UndoTrackedVariables:>{Typeset`show$$, Typeset`bookmarkMode$$},
    UnsavedVariables:>{Typeset`initDone$$},
    UntrackedVariables:>{Typeset`size$$}], "Manipulate",
   Deployed->True,
   StripOnInput->False],
  Manipulate`InterpretManipulate[1]]], "Output", "PluginEmbeddedContent"]
}, Open  ]]
},
WindowSize->{977.32, 2583.55},
Visible->True,
AuthoredSize->{977, 2584},
ScrollingOptions->{"HorizontalScrollRange"->Fit,
"VerticalScrollRange"->Fit},
ShowCellBracket->False,
Deployed->True,
CellContext->Notebook,
TrackCellChangeTimes->False,
Magnification->0.75,
FrontEndVersion->"10.2 for Mac OS X x86 (32-bit, 64-bit Kernel) (July 29, \
2015)",
StyleDefinitions->"Default.nb"
]
(* End of Notebook Content *)

(* Internal cache information *)
(*CellTagsOutline
CellTagsIndex->{}
*)
(*CellTagsIndex
CellTagsIndex->{}
*)
(*NotebookFileOutline
Notebook[{
Cell[CellGroupData[{
Cell[1486, 35, 294, 9, 14, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[1783, 46, 364, 12, 12, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[2150, 60, 384, 12, 12, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[2537, 74, 705, 23, 25, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[3245, 99, 1099, 33, 25, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[4347, 134, 1284, 46, 51, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[5634, 182, 1666, 52, 25, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[7303, 236, 711, 21, 12, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[8017, 259, 560, 17, 12, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[8580, 278, 383, 12, 12, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[8966, 292, 1338, 41, 51, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[10307, 335, 3963, 109, 129, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[14273, 446, 10797, 275, 350, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[25073, 723, 10081, 265, 363, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[35157, 990, 291, 9, 12, "Input",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}],
Cell[35451, 1001, 142, 2, 12, "Output",
 CellOpen->False,
 CellGroupingRules->{GroupTogetherGrouping, 10000.}]
}, Closed]],
Cell[CellGroupData[{
Cell[35630, 1008, 14233, 353, 14, "Input",
 CellOpen->False],
Cell[49866, 1363, 36576, 712, 985, "Output"]
}, Open  ]]
}
]
*)

(* End of internal cache information *)

(* NotebookSignature awpX#opNoeNNWC13fsi@OndR *)
