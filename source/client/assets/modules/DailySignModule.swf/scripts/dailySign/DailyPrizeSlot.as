package dailySign
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DailyPrizeSlot extends Sprite
   {
      
      public static const STATE_RECEIVED:int = 0;
      
      public static const STATE_CLOSE:int = 1;
      
      public static const STATE_CAN_RECEIVE:int = 2;
      
      public static const EVENT_SIGN:String = "event_sign";
      
      private var btn_sign:Button;
      
      private var _day:int;
      
      public var getSign:UISkin;
      
      public var awardBox:UISkin;
      
      public var sp:UISprite;
      
      public function DailyPrizeSlot()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("black_bg3");
         _loc1_.setSize(199,45);
         _loc1_.x = 285;
         addChild(_loc1_);
         this.sp = new UISprite();
         addChild(this.sp);
         this.awardBox = UIManager.getUISkin("dayReward");
         this.awardBox.x = 290;
         this.awardBox.y = 2;
         this.sp.addChild(this.awardBox);
         this.btn_sign = new Button(Globalization.lingqu,TextFormatLib.format_0xFFB932_12px,74,UIManager.getMultiUISkin("btn_normal"));
         this.btn_sign.x = 406;
         this.btn_sign.y = 5;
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
         var str:String = null;
         var i:uint = 0;
         var signMC:UISkin = null;
         var tips:String = null;
         var type:int = 0;
         var qulity:int = 0;
         var color:String = null;
         var day:int = param1;
         var state:int = param2;
         var signID:int = param3;
         this._day = day;
         switch(state)
         {
            case STATE_RECEIVED:
               signMC = UIManager.getUISkin("receieved_small");
               signMC.x = 414;
               signMC.y = 2;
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
         this.getSign = UIManager.getUISkin("register" + day);
         this.getSign.x = 335;
         this.getSign.y = 10;
         this.sp.addChild(this.getSign);
         prizeId = int(XmlManager.signXML.children().(@id == signID).attribute("day_" + this._day));
         max = int(XmlManager.giftPrize[prizeId].attribute("max_prize"));
         str = "";
         i = 1;
         while(i <= max)
         {
            tips = XmlManager.giftPrize[prizeId].attribute("prizeInfo_" + i);
            type = int(XmlManager.giftPrize[prizeId].attribute("type_" + i));
            qulity = int(XmlManager.giftPrize[prizeId].attribute("quality_" + i));
            color = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(qulity));
            tips = StringUtil.substitute("<font color = \'{0}\'>{1}</font>",color,tips);
            str += tips + "\n";
            i++;
         }
         this.sp.setToolTip(str);
      }
      
      override public function get height() : Number
      {
         return 48;
      }
   }
}

