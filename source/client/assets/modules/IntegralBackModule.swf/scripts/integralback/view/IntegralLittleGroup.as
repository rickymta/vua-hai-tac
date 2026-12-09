package integralback.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   
   public class IntegralLittleGroup extends UISprite
   {
      
      private var txtLb:Label;
      
      public var hightBackBtn:Button;
      
      public var middleBackBtn:Button;
      
      public var lowBackBtn:Button;
      
      public var groupId:int;
      
      private var backId:int;
      
      public var comObj:Object;
      
      private var activityName:String;
      
      private var curScore:int;
      
      private var curActTime:Number;
      
      private var rank:int;
      
      private var nameUI:UISkin;
      
      private var curTimeLb:Label;
      
      private var canGetBackLb:Label;
      
      private var nearGetBackAlready:Label;
      
      private var activityIngNotLb:Label;
      
      public function IntegralLittleGroup(param1:int)
      {
         super();
         this.nameUI = UIManager.getUISkin("intergralBackActName" + param1);
         this.nameUI.y = -9;
         addChild(this.nameUI);
         this.txtLb = new Label("",TextFormatLib.format_0xffdb14_14px);
         this.txtLb.x = 95;
         addChild(this.txtLb);
         this.curTimeLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.curTimeLb.x = 110;
         this.curTimeLb.y = 20;
         addChild(this.curTimeLb);
         this.canGetBackLb = new Label(Globalization.getString("integralBackModule.16"),TextFormatLib.format_0x00FF00_12px);
         this.canGetBackLb.x = 250;
         this.canGetBackLb.y = this.txtLb.y;
         this.canGetBackLb.visible = false;
         addChild(this.canGetBackLb);
         this.nearGetBackAlready = new Label(Globalization.getString("integralBackModule.17"),TextFormatLib.format_0xffed89_12px);
         this.nearGetBackAlready.x = 330;
         this.nearGetBackAlready.y = 0;
         addChild(this.nearGetBackAlready);
         this.nearGetBackAlready.visible = false;
         this.activityIngNotLb = new Label(Globalization.getString("integralBackModule.18"),TextFormatLib.format_0xffed89_12px);
         this.activityIngNotLb.x = 330;
         this.activityIngNotLb.y = 0;
         addChild(this.activityIngNotLb);
         this.activityIngNotLb.visible = false;
         this.hightBackBtn = new Button(Globalization.getString("integralBackModule.10"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.hightBackBtn.setTextOffset(0,-2);
         this.hightBackBtn.x = 310;
         this.hightBackBtn.y = 0;
         addChild(this.hightBackBtn);
         this.middleBackBtn = new Button(Globalization.getString("integralBackModule.11"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.middleBackBtn.setTextOffset(0,-2);
         this.middleBackBtn.x = this.hightBackBtn.x + 75;
         this.middleBackBtn.y = this.hightBackBtn.y;
         addChild(this.middleBackBtn);
         this.lowBackBtn = new Button(Globalization.getString("integralBackModule.12"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.lowBackBtn.setTextOffset(0,-2);
         this.lowBackBtn.x = this.middleBackBtn.x + 75;
         this.lowBackBtn.y = this.hightBackBtn.y;
         addChild(this.lowBackBtn);
         this.hightBackBtn.addEventListener(MouseEvent.CLICK,this.hightBackHandler);
         this.middleBackBtn.addEventListener(MouseEvent.CLICK,this.middleBackHandler);
         this.lowBackBtn.addEventListener(MouseEvent.CLICK,this.lowBackHandler);
      }
      
      public function refreshUI(param1:int, param2:Object) : void
      {
         var timeStr:String = null;
         var curtimeStr:String = null;
         var curid:int = param1;
         var curGroupObj:Object = param2;
         var curId:int = curid;
         this.comObj = curGroupObj;
         this.activityName = XmlManager.integralBackXml.children().(@id == curid).attribute("activity");
         this.curScore = curGroupObj.score;
         this.rank = curGroupObj.rank;
         if(this.comObj.canrecieve)
         {
            this.hightBackBtn.visible = true;
            this.middleBackBtn.visible = true;
            this.lowBackBtn.visible = true;
            this.canGetBackLb.visible = true;
         }
         else
         {
            this.hightBackBtn.visible = false;
            this.middleBackBtn.visible = false;
            this.lowBackBtn.visible = false;
            this.canGetBackLb.visible = false;
         }
         this.activityIngNotLb.visible = false;
         if(curGroupObj.show_type == "active_never")
         {
            this.txtLb.text = Globalization.getString("integralBackModule.1");
         }
         else if(curGroupObj.show_type == "active_normal")
         {
            this.curActTime = curGroupObj.time * 1000;
            timeStr = StringToDate.parseDateToShortString(this.curActTime);
            if(curId == 1)
            {
               this.txtLb.htmlText = StringUtil.substitute(Globalization.getString("integralBackModule.13"),this.curScore);
            }
            else if(curId == 2)
            {
               this.txtLb.htmlText = StringUtil.substitute(Globalization.getString("integralBackModule.14"),this.curScore);
            }
            else
            {
               this.txtLb.htmlText = StringUtil.substitute(Globalization.getString("integralBackModule.15"),this.curScore);
            }
            this.curTimeLb.text = "（" + timeStr + "）";
            if(this.comObj.canrecieve)
            {
               this.nearGetBackAlready.visible = false;
            }
            else
            {
               this.nearGetBackAlready.visible = true;
            }
         }
         else if(curGroupObj.show_type == "active_recieved")
         {
            this.curActTime = curGroupObj.time * 1000;
            curtimeStr = StringToDate.parseDateToShortString(this.curActTime);
            this.txtLb.htmlText = StringUtil.substitute(Globalization.getString("integralBackModule.7"),this.curScore);
            this.curTimeLb.text = "（" + curtimeStr + "）";
            this.nearGetBackAlready.visible = true;
         }
         else if(curGroupObj.show_type == "active_not_end")
         {
            this.curActTime = curGroupObj.time * 1000;
            timeStr = StringToDate.parseDateToShortString(this.curActTime);
            if(curId == 1)
            {
               this.txtLb.htmlText = StringUtil.substitute(Globalization.getString("integralBackModule.13"),this.curScore);
            }
            else if(curId == 2)
            {
               this.txtLb.htmlText = StringUtil.substitute(Globalization.getString("integralBackModule.14"),this.curScore);
            }
            else
            {
               this.txtLb.htmlText = StringUtil.substitute(Globalization.getString("integralBackModule.15"),this.curScore);
            }
            this.curTimeLb.text = "（" + timeStr + "）";
            this.activityIngNotLb.visible = true;
         }
      }
      
      private function hightBackHandler(param1:MouseEvent) : void
      {
         this.backId = 3;
         this.sendClickHander();
      }
      
      private function middleBackHandler(param1:MouseEvent) : void
      {
         this.backId = 2;
         this.sendClickHander();
      }
      
      private function lowBackHandler(param1:MouseEvent) : void
      {
         this.backId = 1;
         this.sendClickHander();
      }
      
      private function sendClickHander() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.INTAGRAL_BACK_TYPE_CLICK,{
            "gid":this.groupId,
            "tid":this.backId,
            "score":this.curScore,
            "name":this.activityName
         });
      }
   }
}

