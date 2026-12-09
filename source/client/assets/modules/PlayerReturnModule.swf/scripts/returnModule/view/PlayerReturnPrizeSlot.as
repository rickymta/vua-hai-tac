package returnModule.view
{
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.PrizeSlot;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class PlayerReturnPrizeSlot extends Sprite
   {
      
      public static const STATE_RECEIVED:int = 0;
      
      public static const STATE_UNOPEN:int = 1;
      
      public static const STATE_CAN_RECEIVE:int = 2;
      
      public static const STATE_CANNOT_RECEIVE:int = 3;
      
      public static const EVENT_RECIEVE:String = "event_recieve";
      
      private var btn_sign:Button;
      
      private var box:UIBox;
      
      private var txt_day:Label;
      
      private var _prizeID:int;
      
      public function PlayerReturnPrizeSlot()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("playerReturn_prizebg");
         _loc1_.width = 444;
         addChild(_loc1_);
         this.txt_day = createLabel("",2,16,74,this,"center",TextFormatLib.format_0xFFE932_18px,[FilterLib.glow_0xac3818]);
         this.box = new UIBox();
         this.box.leftSpace = 0;
         this.box.topSpace = 4;
         this.box.lineMaxChildrenNumber = 7;
         this.box.rowMaxChildrenNumber = 1;
         this.box.rowSpace = 3;
         this.box.x = 84;
         addChild(this.box);
         this.btn_sign = new Button(Globalization.lingqu,TextFormatLib.format_0xFFB932_12px,74,UIManager.getMultiUISkin("button_big"));
         this.btn_sign.x = 452;
         this.btn_sign.y = 16;
         addChild(this.btn_sign);
         this.btn_sign.addEventListener(MouseEvent.CLICK,this.recieveHandler);
      }
      
      private function recieveHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(EVENT_RECIEVE,false,false,this._prizeID.toString()));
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
         var _loc8_:UISkin = null;
         var _loc9_:PrizeSlot = null;
         this._prizeID = param3;
         switch(param2)
         {
            case STATE_RECEIVED:
               _loc8_ = UIManager.getUISkin("receieved");
               _loc8_.x = 452;
               addChild(_loc8_);
               this.btn_sign.visible = false;
               break;
            case STATE_UNOPEN:
               this.btn_sign.visible = true;
               this.btn_sign.enabled = false;
               break;
            case STATE_CAN_RECEIVE:
               this.btn_sign.visible = true;
               this.btn_sign.enabled = true;
               break;
            case STATE_CANNOT_RECEIVE:
               this.btn_sign.visible = true;
               this.btn_sign.enabled = false;
         }
         var _loc4_:int = 0;
         var _loc5_:int = int(XmlManager.giftPrize[param3].attribute("max_prize"));
         var _loc6_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc7_:int = 10;
         this.box.clearAllChild(this.box);
         while(_loc4_ < _loc5_)
         {
            _loc9_ = new PrizeSlot();
            _loc9_.setData(param3,_loc4_ + 1,_loc6_);
            this.box.addChild(_loc9_);
            _loc4_++;
         }
         this.txt_day.text = StringUtil.substitute(Globalization.getString("playerReturn.5"),param1);
      }
      
      override public function get height() : Number
      {
         return 48;
      }
   }
}

