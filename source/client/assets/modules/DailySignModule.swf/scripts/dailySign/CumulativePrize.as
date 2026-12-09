package dailySign
{
   import com.greensock.TweenLite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CumulativePrize extends UISprite
   {
      
      public static const CUMULATIVEPRIZE:String = "CUMULATIVEPRIZE";
      
      public var prizeBox:Button;
      
      public var prizeTxt:Label;
      
      public var finishSkin:UISkin;
      
      public var sp:UISprite;
      
      public var id:int;
      
      public var time:Timer;
      
      public function CumulativePrize()
      {
         super();
         this.time = new Timer(100);
         this.sp = new UISprite();
         addChild(this.sp);
         this.finishSkin = UIManager.getUISkin("receieved_small");
         this.finishSkin.visible = false;
         this.finishSkin.x = 5;
         this.finishSkin.y = 5;
         addChild(this.finishSkin);
      }
      
      private function onClick(param1:Event) : void
      {
         if(this.finishSkin.visible)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("daySign.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            dispatchEvent(new Event(CumulativePrize.CUMULATIVEPRIZE));
         }
      }
      
      public function changeData(param1:int, param2:Array) : void
      {
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:String = null;
         this.id = param2[0];
         var _loc3_:int = int(XmlManager.giftPrize[param2[1]].attribute("max_prize"));
         var _loc4_:String = "";
         var _loc5_:uint = 1;
         while(_loc5_ <= _loc3_)
         {
            _loc6_ = XmlManager.giftPrize[param2[1]].attribute("prizeInfo_" + _loc5_);
            _loc7_ = int(XmlManager.giftPrize[param2[1]].attribute("type_" + _loc5_));
            _loc8_ = int(XmlManager.giftPrize[param2[1]].attribute("quality_" + _loc5_));
            _loc9_ = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc8_));
            _loc6_ = StringUtil.substitute("<font color = \'{0}\'>{1}</font>",_loc9_,_loc6_);
            _loc4_ += _loc6_ + "\n";
            _loc5_++;
         }
         this.finishSkin.visible = false;
         this.prizeBox = new Button("",null,70,UIManager.getMultiUISkin("signAddNum" + param1));
         this.prizeBox.x = 5;
         this.prizeBox.y = param1 == 2 ? 12 : 15;
         this.sp.addChild(this.prizeBox);
         this.prizeBox.addEventListener(MouseEvent.CLICK,this.onClick);
         this.prizeBox.setToolTip(_loc4_);
      }
      
      public function onTime(param1:TimerEvent) : void
      {
         if(this.prizeBox.x == 7)
         {
            TweenLite.to(this.prizeBox,0.1,{"x":2});
         }
         else
         {
            TweenLite.to(this.prizeBox,0.1,{"x":7});
         }
      }
   }
}

