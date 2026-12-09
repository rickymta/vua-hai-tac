package mmo.ui.control.text
{
   import com.worlize.gif.GIFPlayer;
   import com.worlize.gif.GIFPlayerWithLoader;
   import com.worlize.gif.GifDataManager;
   import com.worlize.gif.events.GIFPlayerEvent;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.text.TextLineMetrics;
   import flash.utils.ByteArray;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.Config;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   
   public class RichTextArea extends Sprite
   {
      
      public static const DIRECTION_CENTER:String = "center";
      
      public static const DIRECTION_BOTTOM:String = "bottom";
      
      private var _textField:TextField;
      
      private var _cacheTextField:TextField;
      
      private var _txtInfo:Object;
      
      private var _configXML:XML;
      
      private var _richTxt:String;
      
      private var _defaultFormat:TextFormat;
      
      private var _direction:String;
      
      private var _spriteMap:Array;
      
      private var _spriteContainer:Sprite;
      
      private var _spriteMask:Sprite;
      
      private var _this:Sprite;
      
      private const PLACEHOLDER:String = "　";
      
      private const SEPARATOR:String = "[@6dn@]";
      
      private const TYPE_MOVIECLIP:String = "movieClip";
      
      private const TYPE_JPG:String = "jpg";
      
      private const TYPE_GIF:String = "gif";
      
      private const TYPE_UISKIN:String = "uiSkin";
      
      private const STATUS_INIT:String = "init";
      
      private const STATUS_LOADED:String = "loaded";
      
      private const STATUS_NORMAL:String = "normal";
      
      private const STATUS_CHANGE:String = "change";
      
      private const STATUS_CONVERT:String = "convert";
      
      private const STATUS_SCROLL:String = "scroll";
      
      private const STATUS_INPUT:String = "input";
      
      public function RichTextArea(param1:int, param2:int)
      {
         super();
         this._this = this;
         this._spriteMap = new Array();
         this._configXML = new XML();
         this._txtInfo = {
            "cursorIndex":null,
            "firstPartLength":null,
            "lastPartLength":null
         };
         this._cacheTextField = new TextField();
         this._cacheTextField.multiline = true;
         this._defaultFormat = new TextFormat();
         this._defaultFormat.size = 12;
         this._defaultFormat.letterSpacing = 0;
         this._defaultFormat.leading = 3;
         this._textField = new TextField();
         this._textField.width = param1;
         this._textField.height = param2;
         this._textField.defaultTextFormat = this._defaultFormat;
         this._textField.useRichTextClipboard = true;
         this._spriteMask = new Sprite();
         this.drawRectGraphics(this._spriteMask,param1,param2,true);
         this._spriteContainer = new Sprite();
         this._spriteContainer.mask = this._spriteMask;
         this._spriteContainer.mouseChildren = false;
         this._spriteContainer.mouseEnabled = false;
         this._this.addChild(this._textField);
         this._this.addChild(this._spriteContainer);
         this._this.addChild(this._spriteMask);
         this._this.addEventListener(Event.ADDED_TO_STAGE,this.initHandler);
         this._this.addEventListener(Event.UNLOAD,this.unloadHandler);
         this._textField.addEventListener(MouseEvent.CLICK,this.clickHandler);
         this._textField.addEventListener(KeyboardEvent.KEY_DOWN,this.keyHandler);
         this._textField.addEventListener(Event.CHANGE,this.changeHandler);
         this._textField.addEventListener(Event.SCROLL,this.scrollHandler);
         this.direction = DIRECTION_CENTER;
      }
      
      public function set direction(param1:String) : void
      {
         this._direction = param1;
      }
      
      public function appendRichText(param1:String) : void
      {
         var _loc2_:String = this._textField.htmlText;
         _loc2_ += param1;
         this._textField.htmlText = _loc2_;
         this.convert();
      }
      
      public function insertRichText(param1:String, param2:int = -1, param3:int = -1) : void
      {
         param2 = param2 != -1 ? param2 : this._textField.selectionBeginIndex;
         param3 = param3 != -1 ? param3 : this._textField.selectionEndIndex;
         this._textField.replaceText(param2,param3,param1);
         this._textField.setTextFormat(this._defaultFormat,param2,param2 + param1.length);
         this.refreshArr(param2,param1.length - (param3 - param2),false);
         this.controlManager(this.STATUS_CHANGE);
         stage.focus = this._textField;
      }
      
      public function resizeTo(param1:int, param2:int) : void
      {
         this._textField.width = param1;
         this._textField.height = param2;
         this._spriteContainer.x = this._textField.x;
         this._spriteContainer.y = this._textField.y;
         this.drawRectGraphics(this._spriteMask,param1,param2,true);
         this.refresh();
      }
      
      public function autoAdjust() : void
      {
         this._spriteContainer.x = this._textField.x;
         this._spriteContainer.y = this._textField.y;
         this.drawRectGraphics(this._spriteMask,this._textField.width,this._textField.height,true);
         this.refresh();
      }
      
      public function clear() : void
      {
         var _loc1_:UISprite = null;
         this._spriteMap = [];
         this._txtInfo = {};
         this._richTxt = "";
         this._txtInfo = {
            "cursorIndex":null,
            "firstPartLength":null,
            "lastPartLength":null
         };
         while(this._spriteContainer.numChildren)
         {
            _loc1_ = this._spriteContainer.getChildAt(0) as UISprite;
            _loc1_.dispose();
            this._spriteContainer.removeChild(_loc1_);
            _loc1_ = null;
         }
         this._textField.htmlText = "";
         this._cacheTextField.htmlText = "";
      }
      
      private function initHandler(param1:Event) : void
      {
         this._defaultFormat = this._textField.defaultTextFormat;
      }
      
      private function unloadHandler(param1:Event) : void
      {
         this._textField.removeEventListener(MouseEvent.CLICK,this.clickHandler);
         this._textField.removeEventListener(KeyboardEvent.KEY_DOWN,this.keyHandler);
         this._textField.removeEventListener(Event.CHANGE,this.changeHandler);
         this._textField.removeEventListener(Event.SCROLL,this.scrollHandler);
         this._this.removeChild(this._textField);
         this._this.removeChild(this._spriteContainer);
         this._this.removeChild(this._spriteMask);
      }
      
      private function clickHandler(param1:Event) : void
      {
         this.setTextInfo();
      }
      
      private function keyHandler(param1:KeyboardEvent) : void
      {
         this.setDefaultFormat();
         this.setTextInfo();
      }
      
      private function scrollHandler(param1:Event) : void
      {
         if(this._textField.htmlText == null || this._textField.htmlText == "")
         {
            return;
         }
         this.controlManager(this.STATUS_SCROLL);
      }
      
      private function changeHandler(param1:Event) : void
      {
         this.controlManager(this.STATUS_CHANGE);
      }
      
      private function controlManager(param1:String) : void
      {
         if(param1 == this.STATUS_CONVERT)
         {
            this.convert();
         }
         else if(param1 == this.STATUS_CHANGE)
         {
            this.setDefaultFormat();
            this.change();
            this.refresh();
            this.convert();
            this.setTextInfo();
         }
         else if(param1 == this.STATUS_SCROLL)
         {
            this.refresh();
         }
      }
      
      private function convert() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:Object = null;
         var _loc1_:String = this.PLACEHOLDER;
         while(_loc4_ != -1)
         {
            _loc6_ = this.getInfoFormXML(this._textField.text);
            _loc4_ = int(_loc6_.index);
            if(_loc4_ != -1)
            {
               this.refreshArr(_loc4_,_loc1_.length - _loc6_.iconStr.length);
               _loc2_ = int(_loc6_.iconStr.length);
               this._textField.replaceText(_loc6_.index,_loc6_.index + _loc2_,_loc1_);
               this.addIcon(_loc6_);
            }
         }
      }
      
      private function change() : void
      {
         var _loc1_:Object = this.getTextInfo();
         var _loc2_:int = _loc1_.cursorIndex < this._txtInfo.cursorIndex ? int(_loc1_.cursorIndex) : int(this._txtInfo.cursorIndex);
         var _loc3_:int = _loc1_.firstPartLength - this._txtInfo.firstPartLength + _loc1_.lastPartLength - this._txtInfo.lastPartLength;
         if(_loc1_.cursorIndex > this._txtInfo.cursorIndex)
         {
            this.checkTxtFormat(this._txtInfo.cursorIndex,_loc1_.cursorIndex);
         }
         this.refreshIcon(_loc2_,_loc3_);
      }
      
      private function revert() : String
      {
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:Sprite = null;
         var _loc1_:String = this.PLACEHOLDER;
         var _loc2_:int = _loc1_.length;
         var _loc3_:Array = this._spriteMap;
         var _loc4_:* = int(this._spriteMap.length);
         var _loc8_:String = "";
         this._cacheTextField.htmlText = this._textField.htmlText;
         _loc3_.sortOn(["index"],16);
         while(_loc4_--)
         {
            _loc6_ = _loc3_[_loc4_];
            if(_loc6_)
            {
               _loc5_ = int(_loc6_.index);
               this._cacheTextField.replaceText(_loc5_,_loc5_ + _loc2_,_loc6_.iconStr);
            }
         }
         return this._cacheTextField.htmlText;
      }
      
      public function get text() : String
      {
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:Sprite = null;
         var _loc1_:String = this.PLACEHOLDER;
         var _loc2_:int = _loc1_.length;
         var _loc3_:Array = this._spriteMap;
         var _loc4_:* = int(this._spriteMap.length);
         var _loc8_:String = "";
         this._cacheTextField.htmlText = this._textField.htmlText;
         _loc3_.sortOn(["index"],16);
         while(_loc4_--)
         {
            _loc6_ = _loc3_[_loc4_];
            if(_loc6_)
            {
               _loc5_ = int(_loc6_.index);
               this._cacheTextField.replaceText(_loc5_,_loc5_ + _loc2_,_loc6_.iconStr);
            }
         }
         return this._cacheTextField.text;
      }
      
      private function refreshArr(param1:int, param2:int, param3:Boolean = true) : void
      {
         var _loc6_:Object = null;
         var _loc4_:Array = this._spriteMap;
         var _loc5_:int = int(_loc4_.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_)
         {
            _loc6_ = _loc4_[_loc7_];
            if(_loc6_)
            {
               if(_loc6_.index >= param1)
               {
                  _loc6_.index += param2;
               }
            }
            _loc7_++;
         }
         if(param2 != 0)
         {
            if(param3)
            {
               this._textField.setSelection(this._textField.caretIndex + param2,this._textField.caretIndex + param2);
            }
            this.setTextInfo();
         }
      }
      
      private function refresh() : void
      {
         var _loc3_:Object = null;
         var _loc4_:Sprite = null;
         var _loc5_:Rectangle = null;
         var _loc6_:TextLineMetrics = null;
         var _loc7_:int = 0;
         var _loc1_:Array = this._spriteMap;
         var _loc2_:* = int(_loc1_.length);
         while(_loc2_--)
         {
            _loc3_ = _loc1_[_loc2_];
            if(_loc3_)
            {
               _loc4_ = _loc3_.item;
               if(_loc4_)
               {
                  _loc5_ = this._textField.getCharBoundaries(_loc3_.index);
                  if(_loc5_)
                  {
                     _loc6_ = this._textField.getLineMetrics(this._textField.getLineIndexOfChar(_loc3_.index));
                     _loc7_ = _loc5_.height * 0.5 > _loc4_.height ? int(_loc6_.ascent - _loc4_.height) : int((_loc5_.height - _loc4_.height) * 0.5);
                     _loc4_.visible = true;
                     _loc4_.x = _loc5_.x + (_loc5_.width - _loc4_.width) * 0.5;
                     _loc4_.y = _loc5_.y + _loc7_;
                  }
                  else
                  {
                     _loc4_.visible = false;
                  }
               }
            }
         }
         this.setContainerPos();
      }
      
      private function setFormat(param1:int) : void
      {
         var $_format:TextFormat = null;
         var $_item:Sprite = null;
         var $_rec:Rectangle = null;
         var $size:Array = null;
         var $id:int = param1;
         var $_info:Object = this._spriteMap[$id];
         $_item = $_info.item;
         $_format = new TextFormat();
         $_format.font = $_info.iconStr + this.SEPARATOR + $_info.iconType + this.SEPARATOR + $_item.name;
         if(this._direction == DIRECTION_CENTER)
         {
            $_format.size = $_item.height;
            $size = this.getTxtSize($_item.height);
         }
         else
         {
            $_format.size = this._defaultFormat.size;
            $size = this.getTxtSize(int(this._defaultFormat.size));
         }
         try
         {
            $_format.letterSpacing = $_item.width - $size[0];
            this._textField.setTextFormat($_format,$_info.index);
         }
         catch(error:Error)
         {
            trace(error.message);
         }
         $_info.textFormat = $_format;
         $_info.status = this.STATUS_NORMAL;
      }
      
      private function getTxtSize(param1:int) : Array
      {
         var _loc2_:TextField = new TextField();
         var _loc3_:TextFormat = new TextFormat();
         _loc2_.text = this.PLACEHOLDER;
         _loc3_.size = param1;
         _loc2_.setTextFormat(_loc3_);
         return [_loc2_.textWidth - 2,_loc2_.textHeight];
      }
      
      private function checkTxtFormat(param1:int, param2:int) : void
      {
         var _loc4_:TextFormat = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:Object = null;
         var _loc9_:String = null;
         var _loc3_:* = int(param2 - param1);
         while(_loc3_--)
         {
            _loc6_ = param2 - _loc3_ - 1;
            _loc4_ = this._textField.getTextFormat(_loc6_);
            _loc5_ = _loc4_.font;
            if(_loc5_.indexOf(this.SEPARATOR) != -1)
            {
               _loc7_ = _loc5_.split(this.SEPARATOR);
               _loc9_ = this.findIconUrl(_loc7_[0]);
               _loc8_ = {
                  "iconStr":_loc7_[0],
                  "iconType":_loc7_[1],
                  "iconUrl":_loc9_,
                  "index":_loc6_
               };
               if(_loc9_ == null)
               {
                  this._textField.replaceText(_loc6_,_loc6_ + 1,_loc7_[0]);
                  this.refreshArr(_loc6_,_loc7_[0].length - this.PLACEHOLDER.length);
               }
               else
               {
                  this.addIcon(_loc8_);
               }
            }
         }
      }
      
      private function setDefaultFormat() : void
      {
         this._textField.defaultTextFormat = this._defaultFormat;
      }
      
      private function setTextInfo() : void
      {
         this._txtInfo = {
            "cursorIndex":this._textField.caretIndex,
            "firstPartLength":this._textField.caretIndex,
            "lastPartLength":this._textField.length - this._textField.caretIndex
         };
      }
      
      private function getTextInfo() : Object
      {
         return {
            "cursorIndex":this._textField.caretIndex,
            "firstPartLength":this._textField.caretIndex,
            "lastPartLength":this._textField.length - this._textField.caretIndex
         };
      }
      
      private function getTextFieldPos() : Object
      {
         var _loc1_:Number = this._textField.scrollH;
         var _loc2_:* = int(this._textField.scrollV - 1);
         var _loc3_:Number = 0;
         while(_loc2_--)
         {
            _loc3_ += this._textField.getLineMetrics(_loc2_).height;
         }
         return {
            "x":-_loc1_,
            "y":-_loc3_
         };
      }
      
      private function setContainerPos() : void
      {
         var _loc1_:Object = this.getTextFieldPos();
         this._spriteContainer.x = this._textField.x + _loc1_.x;
         this._spriteContainer.y = this._textField.y + _loc1_.y;
      }
      
      private function getInfoFormXML(param1:String) : Object
      {
         var _loc2_:XML = this._configXML;
         var _loc3_:int = _loc2_.icon.length();
         var _loc4_:int = -1;
         var _loc5_:int = -1;
         if(_loc3_ <= 0)
         {
            return null;
         }
         var _loc6_:Object = {
            "index":-1,
            "iconStr":"",
            "iconUrl":"",
            "iconType":""
         };
         var _loc7_:int = 0;
         while(_loc7_ < _loc3_)
         {
            _loc4_ = param1.indexOf(this.getIconStr(_loc7_));
            if(_loc5_ == -1 || _loc4_ != -1 && _loc5_ > _loc4_)
            {
               _loc5_ = _loc4_;
               _loc6_.index = _loc4_;
               _loc6_.iconStr = this.getIconStr(_loc7_);
               _loc6_.iconUrl = this.getIconUrl(_loc7_);
               _loc6_.iconType = this.getIconType(_loc7_);
            }
            _loc7_++;
         }
         return _loc6_;
      }
      
      private function findIconUrl(param1:String) : String
      {
         var _loc2_:XML = this._configXML;
         var _loc3_:int = _loc2_.icon.length();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(this.getIconStr(_loc4_) == param1)
            {
               return this.getIconUrl(_loc4_);
            }
            _loc4_++;
         }
         return null;
      }
      
      private function getIconStr(param1:int) : String
      {
         var _loc2_:XML = this._configXML;
         return _loc2_.icon[param1].@iconStr;
      }
      
      private function getIconUrl(param1:int) : String
      {
         var _loc2_:XML = this._configXML;
         return _loc2_.icon[param1].@iconUrl;
      }
      
      private function getIconType(param1:int) : String
      {
         var _loc2_:XML = this._configXML;
         return _loc2_.icon[param1].@iconType;
      }
      
      private function addIcon(param1:Object) : void
      {
         var $_id:int = 0;
         var $iconInfo:Object = param1;
         var $_onItemLoaded:Function = function(param1:UISprite):void
         {
            _spriteMap.push({
               "item":param1,
               "iconStr":$iconInfo.iconStr,
               "iconType":$iconInfo.iconType,
               "iconUrl":$iconInfo.iconUrl,
               "index":$iconInfo.index,
               "textFormat":null,
               "status":STATUS_INIT
            });
            $_id = _spriteMap.length - 1;
            _spriteContainer.addChild(param1);
            setFormat($_id);
            refresh();
         };
         if($iconInfo.iconType == this.TYPE_MOVIECLIP)
         {
            this.addMovieClip($iconInfo,$_onItemLoaded);
         }
         else if($iconInfo.iconType == this.TYPE_UISKIN)
         {
            this.addUISkin($iconInfo,$_onItemLoaded);
         }
         else if($iconInfo.iconType == this.TYPE_JPG)
         {
            this.addJpg($iconInfo,$_onItemLoaded);
         }
         else if($iconInfo.iconType == this.TYPE_GIF)
         {
            this.addGif($iconInfo,$_onItemLoaded);
         }
      }
      
      private function refreshIcon(param1:int, param2:int) : void
      {
         var _loc5_:Object = null;
         var _loc6_:Sprite = null;
         var _loc7_:TextFormat = null;
         var _loc3_:Array = this._spriteMap;
         var _loc4_:* = int(_loc3_.length);
         while(_loc4_--)
         {
            _loc5_ = _loc3_[_loc4_];
            if(_loc5_)
            {
               _loc6_ = _loc5_.item;
               if(_loc6_)
               {
                  if(_loc5_.index >= param1)
                  {
                     _loc5_.index += param2;
                  }
                  if(_loc5_.index < 0 || _loc5_.index >= this._textField.length)
                  {
                     this._spriteContainer.removeChild(_loc6_);
                     _loc3_[_loc4_] = null;
                     _loc5_ = null;
                  }
                  else
                  {
                     _loc7_ = this._textField.getTextFormat(_loc5_.index);
                     if(_loc5_.status == this.STATUS_NORMAL && _loc7_.font != _loc5_.textFormat.font)
                     {
                        this._spriteContainer.removeChild(_loc6_);
                        _loc3_[_loc4_] = null;
                        _loc5_ = null;
                     }
                  }
               }
            }
         }
      }
      
      private function addMovieClip(param1:Object, param2:Function = null) : void
      {
         var $_sprite:UISprite = null;
         var $_class:Class = null;
         var $_item:MovieClip = null;
         var $info:Object = param1;
         var $onComplete:Function = param2;
         $_sprite = new UISprite();
         if($info.iconUrl == null || $info.iconUrl == "")
         {
            this.drawErrGraphics($_sprite);
         }
         else
         {
            try
            {
               $_class = ApplicationDomain.currentDomain.getDefinition($info.iconUrl) as Class;
               $_item = new $_class();
               $_sprite.addChild($_item);
            }
            catch($e:Error)
            {
               drawErrGraphics($_sprite);
            }
         }
         if($onComplete != null)
         {
            $onComplete($_sprite);
         }
      }
      
      private function addUISkin(param1:Object, param2:Function = null) : void
      {
         var $_sprite:UISprite = null;
         var $_class:Class = null;
         var $info:Object = param1;
         var $onComplete:Function = param2;
         $_sprite = new UISprite();
         if($info.iconUrl == null || $info.iconUrl == "")
         {
            this.drawErrGraphics($_sprite);
         }
         else
         {
            try
            {
               $_sprite.addChild(UIManager.getUISkin($info.iconUrl));
            }
            catch($e:Error)
            {
               drawErrGraphics($_sprite);
            }
         }
         if($onComplete != null)
         {
            $onComplete($_sprite);
         }
      }
      
      private function addJpg(param1:Object, param2:Function = null) : void
      {
         var $_sprite:UISprite = null;
         var $info:Object = param1;
         var $onComplete:Function = param2;
         $_sprite = new UISprite();
         var $_imgLoader:Loader = new Loader();
         var $_onComplete:Function = function(param1:Event):void
         {
            if($onComplete != null)
            {
               $onComplete($_sprite);
            }
         };
         var $_onError:Function = function(param1:Event):void
         {
            drawErrGraphics($_sprite);
            if($onComplete != null)
            {
               $onComplete($_sprite);
            }
         };
         if($info.iconUrl == null || $info.iconUrl == "")
         {
            this.drawErrGraphics($_sprite);
            if($onComplete != null)
            {
               $onComplete($_sprite);
            }
         }
         else
         {
            $_sprite.addChild($_imgLoader);
            $_imgLoader.load(new URLRequest($info.iconUrl));
            $_imgLoader.contentLoaderInfo.addEventListener(Event.COMPLETE,$_onComplete);
            $_imgLoader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,$_onError);
         }
      }
      
      private function addGif(param1:Object, param2:Function = null) : void
      {
         var $_sprite:UISprite = null;
         var $info:Object = param1;
         var $onComplete:Function = param2;
         $_sprite = new UISprite();
         var $_onComplete:Function = function(param1:Event):void
         {
            var _loc2_:GIFPlayer = param1.target as GIFPlayer;
            drawRectGraphics($_sprite,_loc2_.width,_loc2_.height,false,0);
            if($onComplete != null)
            {
               $onComplete($_sprite);
            }
         };
         var $_onError:Function = function(param1:Event):void
         {
            drawErrGraphics($_sprite);
            if($onComplete != null)
            {
               $onComplete($_sprite);
            }
         };
         if($info.iconUrl == null || $info.iconUrl == "")
         {
            this.drawErrGraphics($_sprite);
            if($onComplete != null)
            {
               $onComplete($_sprite);
            }
         }
         else
         {
            this.createGif($_sprite,$info.iconUrl,$_onComplete,$_onError);
         }
      }
      
      public function createGif(param1:Sprite, param2:String, param3:Function = null, param4:Function = null) : void
      {
         var _loc7_:GIFPlayer = null;
         var _loc8_:GIFPlayerWithLoader = null;
         var _loc5_:String = UrlManager.getFaceUrl(param2);
         var _loc6_:ByteArray = Core.dataLib.getByteArray(_loc5_);
         if(GifDataManager.instance.hasGif(_loc5_))
         {
            _loc7_ = GifDataManager.instance.getClone(_loc5_);
            _loc7_.addEventListener(GIFPlayerEvent.COMPLETE,param3);
            param1.addChild(_loc7_);
            _loc7_.dispatchEvent(new GIFPlayerEvent(GIFPlayerEvent.COMPLETE));
         }
         else
         {
            _loc8_ = new GIFPlayerWithLoader();
            param1.addChild(_loc8_);
            _loc8_.addEventListener(GIFPlayerEvent.COMPLETE,param3);
            _loc8_.addEventListener(IOErrorEvent.IO_ERROR,param4);
            if(_loc6_)
            {
               _loc6_.position = 0;
               _loc8_.loadBytes(_loc6_,_loc5_);
            }
            else
            {
               _loc8_.load(new URLRequest(Config.mainAssetsPath + _loc5_));
            }
         }
      }
      
      private function drawErrGraphics(param1:Sprite) : void
      {
         param1.graphics.clear();
         param1.graphics.lineStyle(1,16711680);
         param1.graphics.beginFill(16777215);
         param1.graphics.drawRect(0,0,10,10);
         param1.graphics.moveTo(0,0);
         param1.graphics.lineTo(10,10);
         param1.graphics.moveTo(0,10);
         param1.graphics.lineTo(10,0);
         param1.graphics.endFill();
      }
      
      private function drawRectGraphics(param1:Sprite, param2:int = 10, param3:int = 10, param4:Boolean = false, param5:int = 1) : void
      {
         if(param4)
         {
            param1.graphics.clear();
         }
         param1.graphics.beginFill(0,param5);
         param1.graphics.drawRect(0,0,param2,param3);
         param1.graphics.endFill();
      }
      
      public function get spriteMap() : Array
      {
         return this._spriteMap;
      }
      
      public function get textField() : TextField
      {
         return this._textField;
      }
      
      public function set richText(param1:String) : void
      {
         this.clear();
         this._richTxt = param1;
         this._textField.htmlText = param1;
         if(param1 == null || param1 == "" || this._configXML == null)
         {
            return;
         }
         this.controlManager(this.STATUS_CONVERT);
      }
      
      public function get richText() : String
      {
         return this.revert();
      }
      
      public function set configXML(param1:XML) : void
      {
         this._configXML = param1;
      }
      
      public function get configXML() : XML
      {
         return this._configXML;
      }
      
      public function set defaultTextFormat(param1:TextFormat) : void
      {
         this._defaultFormat = param1;
      }
   }
}

