package game.modules.world.view.com
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.world.utils.WordMapUtil;
   import game.modules.world.view.ProlongTime;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class StateItem extends UISprite
   {
      
      private var lblOutput:Label;
      
      private var lbl1:Label;
      
      private var lbl2:Label;
      
      private var lbl3:Label;
      
      private var lbl4:Label;
      
      private var lbl5:Label;
      
      private var lblTimes:Label;
      
      private var lblSaveTimes:Label;
      
      private var lblshengwang:Label;
      
      private var bmp:AutoLoadBmp;
      
      public var timers:CountTimer;
      
      private var saveTimers:CountTimer;
      
      public var resId:int = -1;
      
      public var pageid:int = -1;
      
      public var port_id:int = -1;
      
      private var btnFree:Button;
      
      private var bg1:UISkin = UIManager.getUISkin("text_bg");
      
      private var bg2:UISkin = UIManager.getUISkin("text_bg");
      
      private var bg3:UISkin = UIManager.getUISkin("text_bg");
      
      private var data:Object;
      
      private var btnGold:UISprite;
      
      private var _btnProlong:UISprite;
      
      public function StateItem()
      {
         super();
         this.lbl1 = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lbl2 = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lbl3 = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lbl4 = new Label(Globalization.getString("Globalization.248"),TextFormatLib.format_0xb2b2b2_12px);
         this.lbl5 = new Label(Globalization.getString("Gl.101"),TextFormatLib.format_0xFFB932_12px);
         this.lblOutput = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblTimes = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.lblSaveTimes = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.lblshengwang = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lbl1.x = this.lbl2.x = this.lbl3.x = 110;
         this.lbl1.y = 10;
         this.lbl2.y = this.lbl1.y + 30;
         this.lbl3.y = this.lbl2.y + 30;
         this.lblOutput.x = this.lblTimes.x = this.lblSaveTimes.x = this.lbl1.x + 65;
         this.lblOutput.y = this.lbl1.y;
         this.lblTimes.y = this.lbl2.y;
         this.lblSaveTimes.y = this.lbl3.y;
         this.bmp = new AutoLoadBmp("");
         this.bmp.y = 10;
         this.timers = new CountTimer();
         this.timers.addEventListener(CountTimer.EVENT_TIMER,this.eventTimer);
         this.timers.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.overTimer);
         this.saveTimers = new CountTimer();
         this.saveTimers.addEventListener(CountTimer.EVENT_TIMER,this.saveTimer);
         this.saveTimers.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.saveTimerOver);
         this.lbl1.text = Globalization.getString("Globalization.245");
         this.lbl2.text = Globalization.getString("Globalization.246");
         this.lbl3.text = Globalization.getString("Globalization.247");
         this._btnProlong = addChild(new UISprite()) as UISprite;
         this._btnProlong.x = 58;
         this._btnProlong.y = 98;
         this._btnProlong.addChild(AssetManager.getObject("btnRes_prolong") as DisplayObject);
         this._btnProlong.addEventListener(MouseEvent.CLICK,this.clickProlong);
         this._btnProlong.visible = false;
         var _loc1_:String = StringUtil.substitute(Globalization.getString("world.1"),WordMapUtil.getCanOpenGoldTime());
         this._btnProlong.setToolTip(_loc1_,UISprite.CENTER_MIDDLE);
         this.btnFree = new Button(Globalization.fangqi,null,50,UIManager.getMultiUISkin("btn_topMenu"));
         addChild(this.btnFree);
         this.btnFree.x = 5;
         this.btnFree.y = 56;
         this.btnFree.setTextOffset(0,-2);
         this.btnFree.addEventListener(MouseEvent.CLICK,this.free);
         this.btnGold = new UISprite();
         addChild(this.btnGold);
         this.btnGold.mouseChildren = true;
         this.btnGold.addChild(AssetManager.getObject("btnRes_gold") as DisplayObject);
         this.btnGold.x = 22;
         this.btnGold.y = 101;
         this.btnGold.addEventListener(MouseEvent.CLICK,this.clickGoldBtn);
         var _loc2_:String = StringUtil.substitute(Globalization.getString("Gl.199"),WordMapUtil.getCanOpenGoldTime());
         this.btnGold.setToolTip(_loc2_,UISprite.CENTER_MIDDLE);
      }
      
      private function clickProlong(param1:Event) : void
      {
         var _loc2_:Number = TimeManager.setTimezoneOffset(this.data.occpuy_time * 1000).time / 1000;
         if(WordMapUtil.isCanOpenGold(_loc2_))
         {
            PopUpCenter.addPopUp(ProlongTime.NAME,new ProlongTime(MainData.getInstance().userData.curSeaPort,this.pageid,this.resId,_loc2_),true,true);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("world.2"),WordMapUtil.getCanOpenGoldTime()),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function checkShow() : void
      {
         if(!this.data.is_excavate)
         {
            this.btnGold.visible = true;
         }
         else
         {
            this.btnGold.visible = false;
         }
         if(this.data.gold_extend_count)
         {
            this._btnProlong.visible = false;
         }
         else
         {
            this._btnProlong.visible = true;
         }
      }
      
      private function clickGoldBtn(param1:Event) : void
      {
         var str:String;
         var okFun:Function = null;
         var event:Event = param1;
         okFun = function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PORT_EXCAVATERESOURCE,[MainData.getInstance().userData.curSeaPort,pageid,resId]);
         };
         var msg:String = null;
         var datax:XML = XmlManager.taojinXml.elements()[0];
         if(!WordMapUtil.checkOpenGoldTimeRange())
         {
            msg = StringUtil.substitute(Globalization.getString("Gl.198"),String(datax.@startTime).substr(0,2) + ":" + String(datax.@startTime).substr(2,2),String(datax.@endTime).substr(0,2) + ":" + String(datax.@endTime).substr(2,2));
         }
         if(!WordMapUtil.isCanOpenGold(TimeManager.setTimezoneOffset(this.data.occpuy_time * 1000).time / 1000))
         {
            return;
         }
         if(msg)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":msg});
            return;
         }
         str = Globalization.getString("Gl.190");
         PopUpCenter.confirmWin(str,okFun,null,0,true);
      }
      
      private function getPageId(param1:int, param2:int) : int
      {
         var _loc3_:Array = XmlManager.seaPortConf[param1].@resGroup.split(",");
         return _loc3_.indexOf(param2.toString()) + 1;
      }
      
      private function free(param1:Event) : void
      {
         var event:Event = param1;
         PopUpCenter.confirmWin(Globalization.getString("Globalization.271"),function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PORT_GIVENUPRESOURCE,[MainData.getInstance().userData.curSeaPort,pageid,resId]);
         },null,0,true);
      }
      
      private function saveTimer(param1:Event) : void
      {
         this.lblSaveTimes.text = this.saveTimers.nextTimeFormat;
      }
      
      private function saveTimerOver(param1:Event) : void
      {
         this.lblSaveTimes.text = Globalization.getString("Globalization.243");
      }
      
      private function overTimer(param1:Event) : void
      {
         this.lblTimes.text = this.timers.nextTimeFormat;
      }
      
      private function eventTimer(param1:Event) : void
      {
         this.lblTimes.text = this.timers.nextTimeFormat;
      }
      
      public function init(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:XML = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         this.btnFree.visible = false;
         this.btnGold.visible = false;
         this.data = param1;
         this.timers.stop();
         this.saveTimers.stop();
         if(param1 is int)
         {
            this.lblshengwang.text = param1.toString();
            this.bg1.setSize(222,27);
            this.bg2.setSize(222,27);
            this.bg3.setSize(222,27);
            addChild(this.bg1);
            addChild(this.bg2);
            addChild(this.bg3);
            addChild(this.lbl4);
            addChild(this.lbl5);
            addChild(this.lblshengwang);
            this.bg2.y = this.bg1.y + 32;
            this.lbl4.y = 3;
            this.lblshengwang.y = this.lbl5.y = this.bg2.y + 3;
            this.bg3.y = this.bg2.y + 32;
            this.lbl4.x = 34;
            this.lbl5.x = 34;
            this.lblshengwang.x = 120;
            return;
         }
         this.lblOutput.text = "";
         this.lblTimes.text = "";
         this.lblSaveTimes.text = "";
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         addChild(_loc2_);
         _loc2_.setSize(222,119);
         this.bmp.x = 5;
         this.bmp.y = 5;
         addChild(this.bg1);
         addChild(this.bg2);
         addChild(this.bg3);
         this.bg1.setSize(145,27);
         this.bg2.setSize(145,27);
         this.bg3.setSize(145,27);
         addChild(this.lbl1);
         addChild(this.lbl2);
         addChild(this.lbl3);
         addChild(this.lblOutput);
         addChild(this.lblTimes);
         addChild(this.lblSaveTimes);
         addChild(this.bmp);
         addChild(this._btnProlong);
         addChild(this.btnGold);
         this.bg1.x = this.bg2.x = this.bg3.x = 55;
         this.lbl3.x = this.lbl2.x = this.lbl1.x = this.bg1.x + 20;
         this.bg1.y = 5;
         this.lblOutput.y = this.lbl1.y = this.bg1.y + 3;
         this.bg2.y = this.bg1.y + 32;
         this.lblTimes.y = this.lbl2.y = this.bg2.y + 3;
         this.bg3.y = this.bg2.y + 32;
         this.lblSaveTimes.y = this.lbl3.y = this.bg3.y + 3;
         this.lblSaveTimes.x = this.lblTimes.x = this.lblOutput.x = this.lbl1.x + 70;
         if(!param1)
         {
            this.bmp.filters = [FilterLib.enbaleFilter];
            this.bmp.setUrl("bitmaps/world/1.png");
         }
         else
         {
            this.checkShow();
            _loc3_ = XmlManager.seaPortConf[MainData.getInstance().userData.curSeaPort].@resGroup.split(",")[param1.page_id - 1];
            _loc4_ = XmlManager.resConf[_loc3_];
            if(!_loc4_)
            {
               trace(param1.page_id);
               return;
            }
            this.btnFree.visible = true;
            addChild(this.btnFree);
            this.port_id = param1.port_id;
            this.pageid = param1.page_id;
            this.resId = param1.resource_id;
            this.lblOutput.text = _loc4_["@resAtt" + param1.resource_id].split(",")[0];
            this.bmp.filters = [];
            _loc5_ = _loc4_["@iconId" + param1.resource_id];
            this.bmp.setUrl("bitmaps/world/" + _loc5_ + ".png");
            this.lblTimes.text = "00:00:00";
            this.lblSaveTimes.text = Globalization.getString("Globalization.250");
            _loc6_ = TimeManager.setTimezoneOffset(param1.due_time * 1000).time / 1000 - TimeManager.getInstance().getTime() / 1000;
            _loc7_ = TimeManager.setTimezoneOffset(param1.protect_time * 1000).time / 1000 - TimeManager.getInstance().getTime() / 1000;
            if(_loc6_ > 0)
            {
               this.timers.start(_loc6_);
            }
            if(_loc7_ > 0)
            {
               this.saveTimers.start(_loc7_);
            }
         }
      }
      
      override public function dispose() : void
      {
         this.saveTimers.removeEventListener(CountTimer.EVENT_TIMER,this.saveTimer);
         this.saveTimers.removeEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.saveTimerOver);
         this.timers.removeEventListener(CountTimer.EVENT_TIMER,this.eventTimer);
         this.timers.removeEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.overTimer);
         this.timers.stop();
         this.saveTimers.stop();
         super.dispose();
      }
   }
}

