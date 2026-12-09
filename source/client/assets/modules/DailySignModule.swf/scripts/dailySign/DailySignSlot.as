package dailySign
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mmo.ui.control.slot.PrizeSlot;
   import util.Globalization;
   
   public class DailySignSlot extends UISprite
   {
      
      public static const STATE_RECEIVED:int = 0;
      
      public static const STATE_CLOSE:int = 1;
      
      public static const STATE_CAN_RECEIVE:int = 2;
      
      public static const EVENT_SIGN:String = "event_sign";
      
      private var btn_sign:Button;
      
      private var _day:int;
      
      private var _state:int;
      
      private var _signID:int;
      
      private var box:UIBox;
      
      private var _horPage:BigPageNavigator;
      
      public function DailySignSlot()
      {
         super();
         this.box = new UIBox();
         this.box.leftSpace = 0;
         this.box.topSpace = 4;
         this.box.lineMaxChildrenNumber = 6;
         this.box.rowMaxChildrenNumber = 1;
         this.box.rowSpace = 3;
         addChild(this.box);
         this.btn_sign = new Button(Globalization.lingqu,TextFormatLib.format_0xFFB932_12px,74,UIManager.getMultiUISkin("button_big"));
         this.btn_sign.x = 314;
         this.btn_sign.y = 16;
         addChild(this.btn_sign);
         this.btn_sign.addEventListener(MouseEvent.CLICK,this.signHandler);
      }
      
      private function signHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(EVENT_SIGN));
      }
      
      private function addItem(param1:String, param2:uint, param3:uint, param4:TextFormat, param5:UISprite) : Label
      {
         var _loc6_:Label = new Label("",param4,[]);
         _loc6_.htmlText = param1;
         _loc6_.selectable = false;
         param5.addChild(_loc6_);
         _loc6_.x = param2;
         _loc6_.y = param3;
         return _loc6_;
      }
      
      private function addLine(param1:UISprite, param2:Number) : void
      {
         var _loc3_:UISkin = UIManager.getUISkin("split_line2");
         _loc3_.width = 150;
         _loc3_.x = 3;
         _loc3_.y = param2 + 26;
         param1.addChild(_loc3_);
      }
      
      public function setData(param1:int, param2:int, param3:int) : void
      {
         var prizeId:int;
         var max:int = 0;
         var lv:int = 0;
         var curY:int = 0;
         var index:int = 0;
         var signMC:UISkin = null;
         var curPage:int = 0;
         var totalPage:int = 0;
         var slot:PrizeSlot = null;
         var day:int = param1;
         var state:int = param2;
         var signID:int = param3;
         this._day = day;
         this._state = state;
         this._signID = signID;
         switch(state)
         {
            case STATE_RECEIVED:
               signMC = UIManager.getUISkin("receieved");
               signMC.x = 322;
               addChild(signMC);
               this.btn_sign.visible = false;
               break;
            case STATE_CLOSE:
               this.btn_sign.visible = true;
               this.btn_sign.enabled = false;
               break;
            case STATE_CAN_RECEIVE:
               this.btn_sign.visible = true;
               this.btn_sign.enabled = true;
         }
         prizeId = int(XmlManager.signXML.children().(@id == signID).attribute("day_" + this._day));
         max = int(XmlManager.giftPrize[prizeId].attribute("max_prize"));
         lv = int(MainData.getInstance().groupData.roleModle.level);
         curY = 10;
         this.box.clearAllChild(this.box);
         index = 0;
         if(max > 6)
         {
            if(!this._horPage)
            {
               this._horPage = new BigPageNavigator(301,55,UIManager.getMultiUISkin("prizeLeftArrow"),UIManager.getMultiUISkin("prizeRightArrow"));
               this._horPage.x = -10;
               this.addChild(this._horPage);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
               this._horPage.totalPage = Math.ceil(max / 6);
            }
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            curPage = int(this._horPage.currentPage);
            totalPage = int(this._horPage.totalPage);
            index = (curPage - 1) * 6;
            max = curPage == totalPage ? max : int(curPage * 6);
         }
         else if(this._horPage)
         {
            this._horPage.visible = false;
         }
         while(index < max)
         {
            slot = new PrizeSlot();
            slot.setData(prizeId,index + 1,lv);
            this.box.addChild(slot);
            index++;
         }
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.setData(this._day,this._state,this._signID);
      }
      
      override public function get height() : Number
      {
         return 48;
      }
   }
}

