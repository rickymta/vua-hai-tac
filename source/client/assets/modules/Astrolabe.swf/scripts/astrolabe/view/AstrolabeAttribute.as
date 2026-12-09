package astrolabe.view
{
   import astrolabe.view.utils.GL;
   import astrolabe.view.utils.TextureName;
   import flash.events.Event;
   import flash.text.TextFieldAutoSize;
   import flash.utils.Dictionary;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import util.Globalization;
   
   public class AstrolabeAttribute extends UISprite
   {
      
      public static const BTN_MAIN_INFO:String = "BTN_MAIN_INFO";
      
      public static const BTN_GIFT_INFO:String = "BTN_GIFT_INFO";
      
      private var _tabPane:TabPane;
      
      private var _mainPane:UISprite;
      
      private var _mainStarAttr:AstrolabeAttrGroup;
      
      private var _giftPane:UISprite;
      
      private var _giftAttrFacBox:UISprite;
      
      private var _giftNo:UISprite;
      
      private var _giftAttrs:Dictionary;
      
      private var _giftAttrNow:AstrolabeAttrGroup;
      
      private var _giftFacNows:Vector.<AstrolabeGiftFacGroup>;
      
      public function AstrolabeAttribute()
      {
         super();
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.ATTR_PANE_BG)) as UISkin;
         _loc2_.setSize(228,524);
         var _loc3_:Label = addChild(new Label(Globalization.getString(GL.ASTROLABE_ATTR),TextFormatLib.format_0xEBCE82_12px_center)) as Label;
         _loc3_.y = 2;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.width = 228;
         this._tabPane = addChild(new TabPane([Globalization.getString(GL.TITLE_MAIN)],0,60)) as TabPane;
         this._tabPane.x = 12;
         this._tabPane.y = 52;
         this._tabPane.showbg(null,200,-8);
         var _loc4_:Button = addChild(new Button(Globalization.getString(GL.BTN_MAIN_INFO),null,88,UIManager.getMultiUISkin(TextureName.ATTR_BTN))) as Button;
         _loc4_.x = 14;
         _loc4_.y = 492;
         _loc4_.name = BTN_MAIN_INFO;
         _loc4_.setTextOffset(0,-2);
         var _loc5_:Button = addChild(new Button(Globalization.getString(GL.BTN_GIFT_INFO),null,88,UIManager.getMultiUISkin(TextureName.ATTR_BTN))) as Button;
         _loc5_.x = 125;
         _loc5_.y = 492;
         _loc5_.name = BTN_GIFT_INFO;
         _loc5_.setTextOffset(0,-2);
         this._giftFacNows = new Vector.<AstrolabeGiftFacGroup>(2,true);
      }
      
      public function setMainPane(param1:Array = null, param2:String = "", param3:Dictionary = null, param4:Dictionary = null) : void
      {
         var _loc5_:UISkin = null;
         if(this._mainPane == null)
         {
            this._mainPane = new UISprite();
            this._mainPane.y = 6;
            this._tabPane.addToTab(this._mainPane,0);
            _loc5_ = this._mainPane.addChild(UIManager.getUISkin(TextureName.TRAIN_BG)) as UISkin;
            _loc5_.setSize(204,236);
         }
         if(Boolean(param1) && Boolean(param1.length) && this._mainStarAttr == null)
         {
            this._initMainStarAttr(param1);
         }
      }
      
      private function _initMainStarAttr(param1:Array) : void
      {
         this._mainStarAttr = this._mainPane.addChild(new AstrolabeAttrGroup(226,param1)) as AstrolabeAttrGroup;
      }
      
      public function setGiftFacEquipNow(param1:String = "", param2:Dictionary = null, param3:Dictionary = null, param4:String = "") : void
      {
         var _loc5_:Label = null;
         if(Boolean(param4) || param1 == "0")
         {
            if(this._giftFacNows[1])
            {
               this._giftFacNows[1].visible = false;
            }
            if(this._giftNo == null)
            {
               this._giftNo = this._mainPane.addChild(new UISprite()) as UISprite;
               this._giftNo.y = 242;
               _loc5_ = this._giftNo.addChild(new Label("",TextFormatLib.format_0xFFB932_14px)) as Label;
               _loc5_.wordWrap = true;
               _loc5_.width = 200;
            }
            _loc5_ = this._giftNo.getChildAt(0) as Label;
            if(param4)
            {
               _loc5_.text = param4;
               _loc5_.x = 2;
               _loc5_.y = 2;
            }
            else
            {
               _loc5_.text = Globalization.getString(GL.GIFT_NO);
               _loc5_.x = 50;
               _loc5_.y = 85;
            }
            this._giftNo.visible = true;
         }
         else
         {
            if(this._giftNo)
            {
               this._giftNo.visible = false;
            }
            this.newGiftFac(this._giftFacNows,1,this._mainPane,param1,param2,param3);
         }
      }
      
      public function setGiftPane(param1:String = "", param2:Array = null, param3:Dictionary = null, param4:Dictionary = null) : void
      {
         var _loc5_:Label = null;
         var _loc6_:UISkin = null;
         if(this._giftPane == null)
         {
            this._tabPane.addTab(Globalization.getString(GL.TITLE_GIFT));
            this._giftPane = new UISprite();
            this._giftPane.y = 6;
            this._tabPane.addToTab(this._giftPane,1);
         }
         if(Boolean(param1) && Boolean(param2))
         {
            if(this._giftAttrFacBox == null)
            {
               this._giftAttrFacBox = this._giftPane.addChild(new UISprite()) as UISprite;
               _loc6_ = this._giftAttrFacBox.addChild(UIManager.getUISkin(TextureName.TRAIN_BG)) as UISkin;
               _loc6_.setSize(204,236);
            }
            this.newGiftFac(this._giftFacNows,0,this._giftAttrFacBox,param1,param3,param4);
            if(Boolean(this._giftAttrNow) && Boolean(this._giftAttrNow.parent))
            {
               this._giftAttrFacBox.removeChild(this._giftAttrNow);
            }
            this._initGiftAttr(param2,param1);
            this._giftAttrFacBox.addChild(this._giftAttrs[param1]);
            this._giftAttrNow = this._giftAttrs[param1];
         }
      }
      
      public function newGiftFac(param1:Vector.<AstrolabeGiftFacGroup>, param2:int, param3:UISprite, param4:String, param5:Dictionary, param6:Dictionary) : void
      {
         if(Boolean(param1[param2]) && Boolean(param1[param2].parent))
         {
            param3.removeChild(param1[param2]);
            param1[param2].dispose();
            param1[param2] = null;
         }
         param1[param2] = param3.addChild(new AstrolabeGiftFacGroup(186,[param5[param4],param6[param4]])) as AstrolabeGiftFacGroup;
         param1[param2].y = 242;
         param1[param2].visible = true;
      }
      
      private function _initGiftAttr(param1:Array, param2:String) : void
      {
         if(this._giftAttrs == null)
         {
            this._giftAttrs = new Dictionary();
         }
         if(this._giftAttrs[param2] == null)
         {
            this._giftAttrs[param2] = new AstrolabeAttrGroup(226,param1);
         }
      }
      
      public function updateContent(param1:Array, param2:String = "") : void
      {
         if(param2 == "")
         {
            if(this._mainStarAttr == null)
            {
               this._initMainStarAttr(param1);
            }
            else
            {
               this._mainStarAttr.setContent(param1);
            }
         }
         else if(Boolean(this._giftAttrs) && Boolean(this._giftAttrs[param2]))
         {
            (this._giftAttrs[param2] as AstrolabeAttrGroup).setContent(param1);
         }
         else
         {
            this._initGiftAttr(param1,param2);
         }
      }
      
      public function get tabPane() : TabPane
      {
         return this._tabPane;
      }
      
      public function get giftAttrFacBox() : UISprite
      {
         return this._giftAttrFacBox;
      }
      
      public function get mainPane() : UISprite
      {
         return this._mainPane;
      }
      
      public function get giftFacNows() : Vector.<AstrolabeGiftFacGroup>
      {
         return this._giftFacNows;
      }
   }
}

