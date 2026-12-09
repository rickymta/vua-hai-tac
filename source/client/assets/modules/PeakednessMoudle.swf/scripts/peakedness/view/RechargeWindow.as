package peakedness.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.events.BaseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.ModelUtilities;
   import util.time.TimeManager;
   
   public class RechargeWindow extends UISprite
   {
      
      public static const RECHARGEWINDOW:String = "RECHARGEWINDOW";
      
      private var timeTxt:Label;
      
      private var timer:CountTimer;
      
      private var rechargeText:Label;
      
      private var rechargeOutText:Label;
      
      private var sc:ScrollPane;
      
      private var sprite:UISprite;
      
      private var box:UIBox;
      
      public var hasGrade:int;
      
      private var startTime:Number;
      
      private var endTime:Number;
      
      private var nowTime:Number;
      
      public var _exchangeWin:RechargePrizeExchangeWin;
      
      public function RechargeWindow()
      {
         var bg:UISkin = null;
         var activittTime:Label = null;
         var sp:UISprite = null;
         var activityTxt:Label = null;
         var activityTxt1:Label = null;
         var activityTxt2:Label = null;
         var shopBg:UISkin = null;
         var idInt:int = 0;
         var xml:XML = null;
         var arr:Array = null;
         super();
         bg = UIManager.getUISkin("group_bg");
         bg.setSize(560,445);
         addChild(bg);
         activittTime = new Label(Globalization.getString("peakednessModule.18"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         activittTime.x = 360;
         activittTime.y = -20;
         addChild(activittTime);
         this.timeTxt = new Label("00:00:00",TextFormatLib.format_0x00FF00_12px);
         this.timeTxt.autoSize = "left";
         sp = new UISprite();
         sp.x = activittTime.x + activittTime.width;
         sp.y = -20;
         sp.addChild(this.timeTxt);
         this.addChild(sp);
         activityTxt = new Label(Globalization.getString("peakednessModule.19"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         activityTxt.x = 15;
         activityTxt.y = 10;
         addChild(activityTxt);
         activityTxt1 = new Label(Globalization.getString("peakednessModule.20"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         activityTxt1.x = 15;
         activityTxt1.y = 30;
         addChild(activityTxt1);
         activityTxt2 = new Label(Globalization.getString("peakednessModule.21"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         activityTxt2.x = 15;
         activityTxt2.y = 50;
         addChild(activityTxt2);
         this.rechargeText = new Label("",TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this.rechargeText.x = 70;
         this.rechargeText.y = 70;
         addChild(this.rechargeText);
         this.rechargeOutText = new Label("",TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this.rechargeOutText.x = 300;
         this.rechargeOutText.y = 70;
         addChild(this.rechargeOutText);
         shopBg = UIManager.getUISkin("text_bg_10");
         shopBg.x = 10;
         shopBg.y = 95;
         shopBg.setSize(536,335);
         addChild(shopBg);
         this.sc = new ScrollPane(540,328);
         this.sc.y = 100;
         addChild(this.sc);
         this.sprite = new UISprite();
         this.sprite.x = 10;
         this.sprite.y = -10;
         this.sc.addToPane(this.sprite);
         this.box = new UIBox();
         this.box.leftSpace = 0;
         this.box.topSpace = 4;
         this.box.lineMaxChildrenNumber = 3;
         this.box.rowSpace = 10;
         this.box.lineSpace = 10;
         this.sprite.addChild(this.box);
         this.timer = new CountTimer();
         this.timer.addEventListener(CountTimer.EVENT_TIMER,this.onCountTimerHandler);
         idInt = int(MainData.getInstance().peakFightData.id);
         xml = XmlManager.peakFight.elements().(@id == idInt)[0];
         this.startTime = ModelUtilities.timeStringToNumber(String(xml.@signTime).split("|")[0]);
         arr = String(xml.@first_Time).split("|");
         this.endTime = ModelUtilities.timeStringToNumber(arr[arr.length - 1]);
         this.nowTime = TimeManager.getInstance().getTime();
         if(this.nowTime > this.startTime && this.nowTime < this.endTime)
         {
            this.timer.start((this.endTime - this.nowTime) / 1000);
            this.getTimerText();
         }
         this._exchangeWin = new RechargePrizeExchangeWin();
         this._exchangeWin.confirmExchange = this.confirmExchangeHandler;
      }
      
      private function confirmExchangeHandler(param1:int, param2:Point, param3:int) : void
      {
         var xml:XML = null;
         var exchangeId:int = param1;
         var itemPoint:Point = param2;
         var exchangeNum:int = param3;
         xml = XmlManager.peak_honor_shop.elements().(@id == exchangeId && @type == 1)[0];
         if(this.hasGrade < int(xml.@cost_num) * exchangeNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakednessModule.25"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         this.dispatchEvent(new BaseEvent(RECHARGEWINDOW,[exchangeId,itemPoint,exchangeNum]));
      }
      
      private function onCountTimerHandler(param1:Event) : void
      {
         this.getTimerText();
      }
      
      private function getTimerText() : void
      {
         var _loc1_:int = this.timer.nextTime / 3600 >> 0;
         var _loc2_:int = _loc1_ / 24 >> 0;
         var _loc3_:Number = this.timer.nextTime % (3600 * 24);
         this.timeTxt.htmlText = StringUtil.substitute(Globalization.getString("peakednessModule.22"),_loc2_,"  " + CountTimer.formatTime(_loc3_,this.timer.showType));
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:RechargeItem = null;
         this.hasGrade = int(param1[1]);
         this.rechargeText.text = StringUtil.substitute(Globalization.getString("peakednessModule.23"),param1[0]);
         this.rechargeOutText.text = StringUtil.substitute(Globalization.getString("peakednessModule.24"),param1[1]);
         var _loc2_:Array = this.getArrItem(param1[2]);
         _loc2_.sortOn("show_sequence",Array.NUMERIC);
         this.box.clearAllChild(this.box);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = new RechargeItem();
            _loc4_.setdata(_loc2_[_loc3_]);
            _loc4_.getBtn.addEventListener(MouseEvent.CLICK,this.itemHandler);
            this.box.addChild(_loc4_);
            _loc3_++;
         }
         this.box.refresh();
      }
      
      private function itemHandler(param1:MouseEvent) : void
      {
         var _loc2_:RechargeItem = RechargeItem(param1.target.parent);
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
         {
            if(_loc2_.type == 0)
            {
               PopUpCenter.addPopUp(RechargePrizeExchangeWin.NAME,this._exchangeWin,true,true);
               this._exchangeWin.setExchangeData(_loc2_.itemId,this.hasGrade);
            }
            else
            {
               if(_loc2_.times <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("peakednessModule.15"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               PopUpCenter.addPopUp(RechargePrizeExchangeWin.NAME,this._exchangeWin,true,true);
               this._exchangeWin.setExchangeData(_loc2_.itemId,this.hasGrade,_loc2_.times);
            }
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("peakednessModule.16"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      private function getArrItem(param1:Object) : Array
      {
         var k:* = undefined;
         var xml:XML = null;
         var data:Object = param1;
         var arr:Array = [];
         for(k in data)
         {
            xml = XmlManager.peak_honor_shop.elements().(@id == k && @type == 1)[0];
            arr.push({
               "id":k,
               "item_id":String(xml.@item_id),
               "cost_num":int(xml.@cost_num),
               "exchange_limit_type":int(xml.@exchange_limit_type),
               "exchange_limit_time":int(xml.@exchange_limit_time) - data[k],
               "show_sequence":int(xml.@show_sequence)
            });
         }
         return arr;
      }
   }
}

