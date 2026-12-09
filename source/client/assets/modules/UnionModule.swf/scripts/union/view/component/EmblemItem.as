package union.view.component
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class EmblemItem extends UISprite
   {
      
      private var _isLock:Boolean;
      
      private var _lockMC:UISprite;
      
      private var _lvlTF:Label;
      
      private var _url:String;
      
      private var _defaultSprite:UISprite;
      
      private var _emblemBitmap:Bitmap;
      
      private var _isDefaultFlag:Boolean;
      
      private var _filter:Array;
      
      public var _lvl:int = 0;
      
      public var _score:int = 0;
      
      public var _id:int;
      
      public var _isSetDefault:Boolean;
      
      public var _emblemName:String;
      
      private var selectSK:UISkin;
      
      private var needLevel:int;
      
      private var overskin:UISkin;
      
      public var isDeficient:Boolean;
      
      public function EmblemItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("icon_bg");
         addChild(_loc1_);
         this.overskin = UIManager.getUISkin("focus_general");
         this.overskin.width = 70;
         this.overskin.height = 70;
         this.overskin.visible = false;
         this.addChild(this.overskin);
         this._lvlTF = new Label("Lv.0",TextFormatLib.format_Verdana_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this._lvlTF.x = 0;
         this._lvlTF.y = 53;
         this._lvlTF.mouseEnabled = false;
         this.addChild(this._lvlTF);
         this.buttonMode = true;
         this.selectSK = UIManager.getUISkin("selected_general");
         this.selectSK.visible = false;
         this.selectSK.x = -4;
         this.selectSK.y = -4;
         this.selectSK.width = 78;
         this.selectSK.height = 78;
         this.addChild(this.selectSK);
         this.addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         this.addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         this.overskin.visible = true;
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         this.overskin.visible = false;
      }
      
      public function setEmblemInfo(param1:int, param2:String, param3:String, param4:int, param5:int, param6:String) : void
      {
         this._id = param1;
         this._url = param2;
         Core.dataLib.load([param2],this.onLoadComplete);
         this._lvlTF.htmlText = param3;
         this._lvl = param4;
         this._score = param5;
         this._isSetDefault = true;
         this._emblemName = param6;
         this._lvlTF.setTextFormat(TextFormatLib.format_Verdana_0xFFB932_12px);
      }
      
      public function setTextColorFilter(param1:Array) : void
      {
         this._filter = param1;
         if(this._emblemBitmap != null)
         {
            this._emblemBitmap.filters = param1;
         }
         this._isSetDefault = false;
         this._lvlTF.setTextFormat(TextFormatLib.format_verdana_0xff0000_12px);
         this.isDeficient = true;
      }
      
      private function onLoadComplete() : void
      {
         if(this._emblemBitmap != null)
         {
            this._emblemBitmap.parent.removeChild(this._emblemBitmap);
            this._emblemBitmap = null;
         }
         this._emblemBitmap = Core.dataLib.getImg(this._url);
         this._emblemBitmap.filters = this._filter;
         this._emblemBitmap.x = 0;
         this._emblemBitmap.y = 0;
         this.addChildAt(this._emblemBitmap,2);
      }
      
      public function set isLock(param1:Boolean) : void
      {
         var _loc2_:UISkin = null;
         this._isLock = param1;
         if(param1)
         {
            if(this._lockMC != null)
            {
               this._lockMC.dispose();
               this._lockMC.parent.removeChild(this._lockMC);
               this._lockMC = null;
            }
            this._lockMC = new UISprite();
            _loc2_ = UIManager.getUISkin("lock_1");
            _loc2_.x = 3;
            _loc2_.y = 3;
            this._lockMC.addChild(_loc2_);
            this._lockMC.mouseChildren = false;
            this._lockMC.mouseEnabled = false;
            addChild(this._lockMC);
         }
         else if(this._lockMC != null)
         {
            this._lockMC && this._lockMC.dispose();
            this._lockMC.parent && removeChild(this._lockMC);
         }
      }
      
      public function get isLock() : Boolean
      {
         return this._isLock;
      }
      
      public function set isDefault(param1:Boolean) : void
      {
         this._isDefaultFlag = param1;
         this.toolTips();
         if(param1)
         {
            if(this._defaultSprite != null)
            {
               this._defaultSprite.dispose();
               this._defaultSprite.parent.removeChild(this._defaultSprite);
               this._defaultSprite = null;
            }
            this._defaultSprite = new UISprite();
            this._defaultSprite.addChild(UIManager.getUISkin("bj_2"));
            this._defaultSprite.x = 55;
            this._defaultSprite.y = 0;
            addChild(this._defaultSprite);
            this._defaultSprite.mouseChildren = false;
            this._defaultSprite.mouseEnabled = false;
         }
         else
         {
            this._defaultSprite && this._defaultSprite.dispose();
            this._defaultSprite && this._defaultSprite.parent && removeChild(this._defaultSprite);
            this._defaultSprite = null;
         }
      }
      
      public function get isDefault() : Boolean
      {
         return this._isDefaultFlag;
      }
      
      private function toolTips() : void
      {
         if(this.isDefault)
         {
            this.setToolTip(Globalization.dangqianhuihui);
         }
         else if(this.isLock)
         {
            setToolTip(StringUtil.substitute(Globalization.jifengoumai,this._score));
         }
         else if(this.isDeficient)
         {
            this.setToolTip(StringUtil.substitute(Globalization.xuyaodengji,this._lvl));
         }
         else
         {
            this.setToolTip(Globalization.shuangjimoren);
         }
      }
      
      public function set selected(param1:Boolean) : void
      {
         this.selectSK.visible = param1;
      }
      
      public function get selected() : Boolean
      {
         return this.selectSK.visible;
      }
   }
}

