package mmo.ui.control.toolTip
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class ToolTipsMore extends UISprite
   {
      
      private var _bgSkin:UISkin;
      
      private var _split:UISkin;
      
      private var _titleLabel:Label;
      
      private var _tipsContainer:Sprite;
      
      private var _tf:TextFormat;
      
      public function ToolTipsMore()
      {
         super();
         this.init();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      private function init() : void
      {
         this._tf = TextFormatLib.format_0xFFFFFF_12px;
         this._tf.leading = 2;
         this._bgSkin = UIManager.getUISkin("info_bg");
         this._bgSkin.width = 160;
         addChild(this._bgSkin);
         this._split = UIManager.getUISkin("split_line2");
         this._split.width = 160;
         addChild(this._split);
         this._titleLabel = new Label("",this._tf);
         this._titleLabel.wordWrap = true;
         this._titleLabel.width = 145;
         this._titleLabel.x = 7;
         this._titleLabel.y = 7;
         addChild(this._titleLabel);
         this._tipsContainer = new Sprite();
         this._tipsContainer.x = 7;
         addChild(this._tipsContainer);
      }
      
      public function showTips(param1:Object, param2:DisplayObjectContainer, param3:Number, param4:Number, param5:Number, param6:Number) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:String = null;
         var _loc10_:Label = null;
         this.x = param3;
         this.y = param4;
         this._titleLabel.text = param1.title ? param1.title : "";
         this._titleLabel.htmlText = param1.title ? param1.title : "";
         this._split.y = this._titleLabel.y + this._titleLabel.height;
         this._tipsContainer.y = this._split.y + 4;
         if(param1.info != null)
         {
            _loc8_ = 0;
            while(_loc8_ < param1.info.length)
            {
               _loc9_ = param1.info[_loc8_];
               _loc10_ = new Label(_loc9_,this._tf);
               _loc10_.wordWrap = true;
               _loc10_.width = 145;
               _loc10_.htmlText = _loc9_;
               _loc10_.y = _loc7_;
               this._tipsContainer.addChild(_loc10_);
               _loc7_ += _loc10_.height + 2;
               _loc8_++;
            }
         }
         if(param2 == null)
         {
            return;
         }
         param2.addChild(this);
         this._bgSkin.height = this._tipsContainer.y + this._tipsContainer.height + 20;
         if(this.y + this.height > param6)
         {
            this.y = param6 - this.height;
         }
         if(this.x + this.width > param5)
         {
            this.x = param5 - this.width;
         }
         this.x < 0 && (this.x = 0);
         this.y < 0 && (this.y = 0);
      }
      
      public function hideTips() : void
      {
         while(this._tipsContainer.numChildren)
         {
            this._tipsContainer.removeChildAt(0);
         }
         this.parent && this.parent.removeChild(this);
      }
   }
}

