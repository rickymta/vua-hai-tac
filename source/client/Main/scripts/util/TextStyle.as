package util
{
   import flash.display.DisplayObjectContainer;
   import flash.filters.GlowFilter;
   import flash.text.StyleSheet;
   import flash.text.TextField;
   
   public class TextStyle
   {
      
      public static const CHAR_COMMA:String = ",";
      
      public static const CHAR_AND:String = "&";
      
      public static const CHAR_UNDERLINE:String = "_";
      
      public static const CHAR_HYPHEN:String = "-";
      
      public static const CHAR_ELLIPSIS:String = "…";
      
      public static const CHAR_SlASH:String = "/";
      
      public static const CHAR_VERTICAL_BARS:String = "|";
      
      public static const CHAR_COMMA_CN:String = "，";
      
      public static const CHAR_BREAK:String = "\n";
      
      public static const CHAR_RETURN_WRAP:String = "\r\n";
      
      public static const NAN:String = "NaN";
      
      public static const R_CN_COMMA_DUN:RegExp = /[，、]/g;
      
      public static const P_START:String = "<p>";
      
      public static const P_END:String = "</p>";
      
      public static const BR:String = "<br>";
      
      public static const SPAN_END:String = "</span>";
      
      public static const CLASS:String = "class";
      
      public static const FONT_RED_START:String = "<font color=\'#FF0000\'>";
      
      public static const FONT_END:String = "</font>";
      
      public static const LINK_NAME_U:String = "<a href=\'event:{_DATA_}\'><font color=\'#{_COLOR_}\'><u>{_NAME_}</u></font></a>";
      
      public static const LINK_NAME:String = "<a href=\'event:{_DATA_}\'><font color=\'#{_COLOR_}\'>{_NAME_}</font></a>";
      
      public static const SPAN_HIDE:String = "<span class=\'hide\'>";
      
      public static const INIT_REPORT_CSS:String = "p{leading:2;}";
      
      public static const LINK_CSS:String = "a:hover{color:#FF0000;} a:visited{color:#990000;} a:active{color:#000000;} .hide{display:none;}";
      
      public static const R_SPAN_6:RegExp = /{_SPAN_(.{6})_}/g;
      
      public static const R_SPAN_END:RegExp = /{_SPAN_END_}/g;
      
      public static const R_BR:RegExp = /{_BR_}/g;
      
      public static const R_COLOR:RegExp = /{_COLOR_}/g;
      
      public static const R_DATA:RegExp = /{_DATA_}/g;
      
      public static const R_NAME:RegExp = /{_NAME_}/g;
      
      private static const T_CSS_SPAN:String = " .SPAN_{_COLOR_}{color:#{_COLOR_};} ";
      
      private static const T_HTML_SPAN:String = "<span class=\'SPAN_{_COLOR_}\'>";
      
      public function TextStyle()
      {
         super();
      }
      
      public static function replaceStyle(param1:String, param2:Vector.<RegExp>, param3:Vector.<String>) : Vector.<String>
      {
         var replFN:Function;
         var rep:String = null;
         var css:String = null;
         var color:String = null;
         var i:int = 0;
         var content:String = param1;
         var regExps:Vector.<RegExp> = param2;
         var reps:Vector.<String> = param3;
         css = "";
         var max:int = regExps.length - 1;
         i = max;
         while(i > -1)
         {
            replFN = function():String
            {
               if(reps[i] == CLASS)
               {
                  color = arguments[1];
                  if(css.indexOf(color) == -1)
                  {
                     css += T_CSS_SPAN.replace(R_COLOR,color);
                  }
                  rep = T_HTML_SPAN.replace(R_COLOR,color);
               }
               else
               {
                  rep = reps[i];
               }
               return rep;
            };
            content = content.replace(regExps[i],replFN);
            i--;
         }
         return VectorUtilities.getFixedString([content,css]);
      }
      
      public static function createFieldHTMLText(param1:Vector.<String>, param2:Number = 0, param3:Number = 0, param4:Number = 0, param5:Number = 0, param6:String = "", param7:Array = null, param8:DisplayObjectContainer = null) : TextField
      {
         var _loc11_:StyleSheet = null;
         var _loc9_:TextField = new TextField();
         if(param8)
         {
            param8.addChild(_loc9_);
         }
         _loc9_.x = param4;
         _loc9_.y = param5;
         _loc9_.filters = param7 || [new GlowFilter(2565927,1,2,2,10)];
         _loc9_.multiline = true;
         _loc9_.wordWrap = true;
         _loc9_.selectable = false;
         _loc9_.mouseWheelEnabled = false;
         var _loc10_:String = param6;
         if(param1[1])
         {
            _loc10_ += param1[1];
         }
         if(_loc10_)
         {
            _loc11_ = new StyleSheet();
            _loc11_.parseCSS(_loc10_);
            _loc9_.styleSheet = _loc11_;
            _loc9_.htmlText = P_START + param1[0] + P_END;
         }
         else
         {
            _loc9_.htmlText = param1[0];
         }
         if(param2)
         {
            _loc9_.width = param2;
         }
         else
         {
            _loc9_.width = _loc9_.textWidth + 4;
         }
         if(param3)
         {
            _loc9_.height = param3;
         }
         else
         {
            _loc9_.height = _loc9_.textHeight + 4;
         }
         return _loc9_;
      }
      
      public static function formatTime(param1:Number, param2:Number = NaN, param3:Number = NaN, param4:Boolean = false, param5:String = "", param6:Boolean = false, param7:Boolean = true) : String
      {
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc8_:String = "";
         var _loc9_:String = "";
         var _loc10_:String = "";
         var _loc11_:String = "";
         var _loc16_:Number = param1;
         if(Boolean(param3) || param3 == 0)
         {
            _loc16_ = Number(param3 - param1);
         }
         if(_loc16_ <= 0 || (Boolean(param2 || param2 == 0)) && Boolean(param1 < param2))
         {
            _loc12_ = 0;
            _loc13_ = 0;
            _loc14_ = 0;
            _loc15_ = 0;
            if(param5)
            {
               _loc11_ = param5;
            }
         }
         else
         {
            if(_loc16_ == param1)
            {
               _loc13_ = new Date(_loc16_).getHours();
            }
            else if(param6)
            {
               _loc13_ = int(_loc16_ / 3600000 % 24);
               _loc12_ = int((int(_loc16_ / 3600000) - _loc13_) / 24);
            }
            else
            {
               _loc13_ = int(_loc16_ / 3600000);
            }
            _loc14_ = int(_loc16_ / 60000 % 60);
            _loc15_ = int(_loc16_ / 1000 % 60);
         }
         var _loc17_:String = ":";
         if(param7)
         {
            _loc17_ = " : ";
         }
         if(!_loc11_)
         {
            if(param4)
            {
               _loc13_ = NaN;
            }
            if(Boolean(_loc13_) || _loc13_ == 0)
            {
               _loc8_ = _loc13_ > 9 ? String(_loc13_) + _loc17_ : "0" + _loc13_ + _loc17_;
            }
            if(Boolean(_loc14_) || _loc14_ == 0)
            {
               _loc9_ = _loc14_ > 9 ? String(_loc14_) + _loc17_ : "0" + _loc14_ + _loc17_;
            }
            if(Boolean(_loc15_) || _loc15_ == 0)
            {
               _loc10_ = _loc15_ > 9 ? String(_loc15_) : "0" + _loc15_;
            }
            if(param6)
            {
               _loc11_ = _loc12_ + CHAR_COMMA + _loc8_ + CHAR_COMMA + _loc9_ + CHAR_COMMA + _loc10_;
            }
            else
            {
               _loc11_ = _loc8_ + _loc9_ + _loc10_;
            }
         }
         return _loc11_;
      }
      
      public static function getfiniteDecimals(param1:Number, param2:int, param3:Boolean = true) : String
      {
         var _loc5_:String = null;
         var _loc7_:* = 0;
         var _loc4_:Array = String(param1).split(".");
         var _loc6_:String = _loc4_[0];
         if(_loc4_.length == 2)
         {
            _loc5_ = String(_loc4_[1]).substr(0,param2);
            if(param3)
            {
               _loc7_ = int(_loc5_.length - 1);
               while(_loc7_ > -1)
               {
                  if(_loc5_.charAt(_loc7_) != "0")
                  {
                     break;
                  }
                  _loc5_ = _loc5_.slice(0,_loc7_);
                  _loc7_--;
               }
            }
            if(_loc5_.length)
            {
               _loc6_ += "." + _loc5_;
            }
         }
         return _loc6_;
      }
      
      public static function hoursMinSec(param1:Number) : String
      {
         var _loc2_:Date = new Date();
         _loc2_.setTime(param1);
         var _loc3_:Number = _loc2_.hours;
         var _loc4_:Number = _loc2_.minutes;
         var _loc5_:Number = _loc2_.seconds;
         var _loc6_:String = _loc3_ > 9 ? String(_loc3_) + " : " : "0" + _loc3_ + " : ";
         var _loc7_:String = _loc4_ > 9 ? String(_loc4_) + " : " : "0" + _loc4_ + " : ";
         var _loc8_:String = _loc5_ > 9 ? String(_loc5_) : "0" + _loc5_;
         return _loc6_ + _loc7_ + _loc8_;
      }
      
      public static function formatTimeUnderlinedColon(param1:Array) : String
      {
         return param1[0] + "-" + param1[1] + "-" + param1[2] + " " + param1[3] + ":" + param1[4] + ":" + param1[5];
      }
   }
}

