package mmo.ui.control.tab
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.event.TabEvent;
   import mmo.utils.Guid;
   
   public class TabPane extends UISprite
   {
      
      public static var Top:int = 0;
      
      public static var Bottom:int = 1;
      
      protected var paneArr:Array = [];
      
      protected var tabArr:Array = [];
      
      protected var onIndex:int = -1;
      
      protected var _dir:int;
      
      private var _h:int;
      
      private var _w:int;
      
      private var _gap:int;
      
      private var _tabBtnW:int;
      
      private var gpName:String;
      
      private var _skinArr:Vector.<UISkin>;
      
      private var _lblOffsetY:int;
      
      private var _checkTextFormat:TextFormat = TextFormatLib.format_0xFFB932_12px;
      
      private var _normalTextFormat:TextFormat = TextFormatLib.format_0xFFF5CE_12px;
      
      private var bgskin:UISkin;
      
      public function TabPane(param1:Array = null, param2:int = 0, param3:int = 0, param4:int = 100, param5:int = 100, param6:Vector.<UISkin> = null, param7:int = 6)
      {
         var _loc8_:int = 0;
         super();
         this._dir = param2;
         this._h = param4;
         this._w = param5;
         this._tabBtnW = param3;
         this.gpName = Guid.getUID();
         this._skinArr = param6 ? param6 : UIManager.getMultiUISkin("tab_up");
         this._lblOffsetY = param7;
         if(param1)
         {
            _loc8_ = 0;
            while(_loc8_ < param1.length)
            {
               this.addItem(param1[_loc8_]);
               _loc8_++;
            }
         }
         this.selectedIndex = 0;
         updateUI();
      }
      
      public function showbg(param1:UISkin = null, param2:Number = 130, param3:Number = -10) : void
      {
         if(this.bgskin)
         {
            this.removeChild(this.bgskin);
            this.bgskin.dispose();
         }
         this.bgskin = param1 || UIManager.getUISkin("tab_bg");
         addChildAt(this.bgskin,0);
         this.bgskin.x = param3;
         this.bgskin.width = param2;
         this.updateUI();
      }
      
      public function set checkTextFormat(param1:TextFormat) : void
      {
         this._checkTextFormat = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this.tabArr.length)
         {
            this.tabArr[_loc2_].checkTextFormat = this._checkTextFormat;
            _loc2_++;
         }
      }
      
      public function set normalTextFormat(param1:TextFormat) : void
      {
         this._normalTextFormat = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this.tabArr.length)
         {
            this.tabArr[_loc2_].normalTextFormat = this._normalTextFormat;
            _loc2_++;
         }
      }
      
      override public function set width(param1:Number) : void
      {
         this._w = param1;
         updateUI();
      }
      
      override public function set height(param1:Number) : void
      {
         this._h = param1;
         updateUI();
      }
      
      public function setTabNameArr(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            this.addItem(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      private function makeSkinArr() : Vector.<UISkin>
      {
         var _loc1_:Vector.<UISkin> = new Vector.<UISkin>();
         var _loc2_:int = 0;
         while(_loc2_ < this._skinArr.length)
         {
            _loc1_[_loc2_] = this._skinArr[_loc2_].clone();
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function addItem(param1:String, param2:int = -1) : void
      {
         var _loc3_:TabButton = new TabButton(param1,this.makeSkinArr(),this.gpName);
         _loc3_.isCheck = false;
         this._tabBtnW && (_loc3_.width = this._tabBtnW);
         _loc3_.checkTextFormat = this._checkTextFormat;
         _loc3_.normalTextFormat = this._normalTextFormat;
         _loc3_.offsetY = this._lblOffsetY;
         _loc3_.addEventListener(MouseEvent.CLICK,this.onClickTab);
         this.addChild(_loc3_);
         var _loc4_:UISprite = new UISprite();
         this.addChild(_loc4_);
         _loc4_.mouseEnabled = false;
         _loc4_.visible = false;
         if(param2 != -1)
         {
            this.tabArr.splice(param2,0,_loc3_);
            this.paneArr.splice(param2,0,_loc4_);
         }
         else
         {
            this.tabArr.push(_loc3_);
            this.paneArr[this.tabArr.length - 1] = _loc4_;
         }
      }
      
      override protected function updateDisplay() : void
      {
         this.resetLocation();
      }
      
      public function set Gap(param1:int) : void
      {
         this._gap = param1;
         this.resetLocation();
      }
      
      public function setTabBtnWidth(param1:Number) : void
      {
         var _loc2_:TabButton = null;
         for each(_loc2_ in this.tabArr)
         {
            _loc2_.width = param1;
         }
         this.resetLocation();
      }
      
      private function resetLocation() : void
      {
         var _loc4_:TabButton = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         switch(this._dir)
         {
            case TabPane.Top:
               _loc2_ = 0 - this.tabArr[0].height;
               this.bgskin && (this.bgskin.y = this.bgskin.height * -1 + 1);
               break;
            case TabPane.Bottom:
               _loc2_ = this._h;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.tabArr.length)
         {
            _loc4_ = this.tabArr[_loc3_];
            _loc4_.y = _loc2_;
            if(_loc4_.visible)
            {
               _loc4_.x = _loc1_;
               _loc1_ = _loc1_ + _loc4_.width + this._gap;
            }
            _loc3_++;
         }
      }
      
      protected function onClickTab(param1:MouseEvent) : void
      {
         this.selectedIndex = this.tabArr.indexOf(TabButton(param1.currentTarget));
      }
      
      public function get selectedIndex() : int
      {
         return this.onIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         if(!this.tabArr[param1])
         {
            return;
         }
         if(this.onIndex != -1)
         {
            this.tabArr[this.onIndex].mouseEnabled = true;
         }
         this.tabArr[param1].mouseEnabled = false;
         this.tabArr[param1].isCheck = true;
         this.hideAllPane();
         UISprite(this.paneArr[param1]).visible = true;
         this.onIndex = param1;
         dispatchEvent(new Event(TabEvent.Tab_IndexChange));
      }
      
      public function addToTab(param1:DisplayObject, param2:int) : void
      {
         UISprite(this.paneArr[param2]).addChild(param1);
      }
      
      public function removeFromTab(param1:DisplayObject, param2:int) : void
      {
         UISprite(this.paneArr[param2]).removeChild(param1);
      }
      
      protected function hideAllPane() : void
      {
         var _loc1_:UISprite = null;
         for each(_loc1_ in this.paneArr)
         {
            _loc1_.visible = false;
         }
      }
      
      public function getTabpanObj(param1:TabPane, param2:int, param3:String) : UISprite
      {
         return UISprite(param1.paneArr[param2].getChildByName(param3));
      }
      
      public function addTab(param1:String, param2:int = -1) : void
      {
         if(param2 >= 0 && param2 >= this.tabArr.length)
         {
            return;
         }
         this.addItem(param1,param2);
         updateUI();
      }
      
      public function delTab(param1:int) : void
      {
         var _loc2_:UISprite = this.tabArr[param1];
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:UISprite = this.paneArr[param1];
         this.removeChild(_loc3_);
         this.removeChild(_loc2_);
         _loc2_.dispose();
         this.tabArr.splice(param1,1);
         this.paneArr.splice(param1,1);
         if(param1 == this.onIndex)
         {
            this.onIndex = -1;
         }
         updateUI();
      }
      
      public function getTabButton(param1:int) : TabButton
      {
         return this.tabArr[param1] as TabButton;
      }
      
      public function setTabActive(param1:int, param2:Boolean) : void
      {
         TabButton(this.tabArr[param1]).enabled = param2;
      }
      
      public function setTabVisible(param1:int, param2:Boolean) : void
      {
         TabButton(this.tabArr[param1]).visible = param2;
         this.resetLocation();
      }
   }
}

