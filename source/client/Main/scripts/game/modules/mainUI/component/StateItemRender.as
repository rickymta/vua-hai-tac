package game.modules.mainUI.component
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.core.scene.GameScene;
   import game.manager.UIManager;
   import game.modules.mainUI.data.StateInfo;
   import game.modules.mainUI.data.StateLib;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class StateItemRender extends UISprite
   {
      
      public static const OPENMODULE:String = "openModule";
      
      public static const SPEED_CD:String = "speedCD";
      
      public static const OPENBUILDING:String = "openBuilding";
      
      public static const ENTER_GAMESCIENCE:String = "enterGameScience";
      
      public static const BUILD_CDOVER:String = "buildCdOver";
      
      public static const FRESH_STATE:String = "freshState";
      
      public static const OPEN_ARENA:String = "openArena";
      
      private var icon:UISkin;
      
      private var content:StateRichText;
      
      private var txt_cd:Label;
      
      private var btn_cd:ImgButton;
      
      private var timer:Timer;
      
      private var stateData:StateInfo;
      
      private var _isTown:Boolean;
      
      private const NORMALCOLOR:uint = ColorLib.green;
      
      private const OVERCOLOR:uint = ColorLib.grey;
      
      private const CDCOLOR:uint = ColorLib.green;
      
      private const CDCOLOR2:uint = ColorLib.color_48B0F0;
      
      private const FREEZECOLOR:uint = ColorLib.red;
      
      private var curCDColor:uint;
      
      public function StateItemRender()
      {
         super();
         this.content = new StateRichText(160,false);
         addChild(this.content);
         this.txt_cd = new Label("00:00:00",TextFormatLib.format_verdana_0xff0000_12px);
         this.txt_cd.textColor = ColorLib.red;
         this.txt_cd.visible = false;
         addChild(this.txt_cd);
         this.btn_cd = new ImgButton(UIManager.getMultiUISkin("btn_CD"));
         this.btn_cd.y = 2;
         this.txt_cd.visible = false;
         addChild(this.btn_cd);
         this.btn_cd.addEventListener(MouseEvent.CLICK,this.speedCDHandler);
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.timerChange);
         this.content.addEventListener(TextEvent.LINK,this.onLink);
         this.resetPosition();
      }
      
      private function resetPosition() : void
      {
         this.txt_cd.x = this.content.x + this.content.textWidth + 2;
         this.btn_cd.x = this.txt_cd.x + this.txt_cd.textWidth + 2;
      }
      
      private function speedCDHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:String = "";
         switch(this.stateData.stateID)
         {
            case StateLib.STRENGTHEN_CD:
               _loc2_ = NoticeConst.CS_STRENGTHEN_CD;
               break;
            case StateLib.BATTLE_CD:
               _loc2_ = NoticeConst.CS_COPY_CLEARFIGHTCDBYGOLD;
               break;
            case StateLib.STUDY_CD:
               _loc2_ = NoticeConst.CS_SCITECH_CLEARCDTIMEBYGOLD;
               break;
            case StateLib.TRAINHERO_CD:
               _loc2_ = NoticeConst.CS_HERO_CLEARCDBYGOLD;
               break;
            case StateLib.SAILING_CD:
               _loc2_ = NoticeConst.CS_CAPTAIN_CLEARSAILCD;
               break;
            case StateLib.ROOMBUILDING_CD:
               _loc2_ = NoticeConst.CS_SAILBOST_CLEARCD;
               _loc3_ = this.stateData.buildID.toString();
               break;
            case StateLib.PRODUCE_CD:
               _loc2_ = NoticeConst.CS_CDTIME_KITCHEN;
               _loc3_ = "cook";
               break;
            case StateLib.BATTLE_AREA_CD:
               _loc2_ = NoticeConst.CS_CLEAR_ARENA_CD;
               break;
            case StateLib.REASOURCE_CD:
               _loc2_ = NoticeConst.CS_PORT_RESETPLUNDERCDBYGOLD;
         }
         this.dispatchEvent(new DataEvent(SPEED_CD,false,false,_loc2_ + "|" + _loc3_));
      }
      
      private function onLink(param1:TextEvent) : void
      {
         var _loc2_:String = param1.text.split("|")[0];
         var _loc3_:String = param1.text.split("|")[1];
         if(_loc2_ == "module")
         {
            if(this.stateData.stateID == StateLib.ROOMBUILDING_CD)
            {
               dispatchEvent(new DataEvent(ENTER_GAMESCIENCE,false,false,_loc3_));
               return;
            }
            if(this.stateData.stateID == StateLib.BATTLE_AREA_CD)
            {
               dispatchEvent(new Event(OPEN_ARENA));
               return;
            }
            if(this.stateData.stateID == StateLib.REASOURCE_HOLD_CD)
            {
               AppFacade.instance.sendNotification(NoticeConst.ENTER_WORLDRES_SELF);
               return;
            }
            _loc3_ = _loc3_ + "|" + this.stateData.stateID;
            dispatchEvent(new DataEvent(OPENMODULE,false,false,_loc3_));
         }
         else if(param1.text == "openBuilding")
         {
            dispatchEvent(new Event(OPENBUILDING));
         }
      }
      
      private function timerChange(param1:TimerEvent) : void
      {
         var _loc2_:Number = this.stateData.cdOverTime - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ <= 0)
         {
            this.timer.stop();
            this.txt_cd.text = "00:00:00";
            this.stateData.freeze = false;
            if(this.stateData.stateID == StateLib.ROOMBUILDING_CD)
            {
               dispatchEvent(new DataEvent(BUILD_CDOVER,false,false,this.stateData.buildID.toString()));
            }
            else
            {
               dispatchEvent(new DataEvent(FRESH_STATE,false,false,this.stateData.stateID.toString()));
            }
         }
         else
         {
            this.setCDTime(_loc2_);
         }
      }
      
      private function setCDTime(param1:int) : void
      {
         if(param1 <= 0)
         {
            return;
         }
         this.txt_cd.text = CountTimer.formatTime(param1,CountTimer.showType_hour_minutes_seconds);
      }
      
      public function setStateData(param1:StateInfo, param2:Boolean = false) : void
      {
         this.stateData = param1;
         this._isTown = param2;
         this.timer.stop();
         this.timer.reset();
         this.icon && this.icon.parent && removeChild(this.icon);
         switch(param1.stateID)
         {
            case StateLib.STRENGTHEN_CD:
               this.icon = UIManager.getUISkin("state_strengthen");
               this.curCDColor = this.CDCOLOR;
               this.setTwoStateShow(param1,Globalization.canStrengthen,ModuleName.module_Strengthen);
               break;
            case StateLib.STUDY_CD:
               this.icon = UIManager.getUISkin("state_study");
               this.curCDColor = this.CDCOLOR;
               this.setTwoStateShow(param1,Globalization.canStudy,ModuleName.module_ResearchWin);
               break;
            case StateLib.TRAINHERO_CD:
               this.icon = UIManager.getUISkin("state_train");
               this.curCDColor = this.CDCOLOR;
               this.setTwoStateShow(param1,Globalization.canrapid,ModuleName.module_TrainModule);
               break;
            case StateLib.PRODUCE_CD:
               this.icon = UIManager.getUISkin("state_kitchen");
               this.curCDColor = this.CDCOLOR2;
               this.setThreeStateShow(param1,Globalization.canProduce,Globalization.produceOver,ModuleName.module_Kitchen);
               break;
            case StateLib.BATTLE_CD:
               this.icon = UIManager.getUISkin("state_battle");
               this.curCDColor = this.CDCOLOR2;
               this.setThreeStateShow(param1,Globalization.canBattle,Globalization.noneMovement,null);
               break;
            case StateLib.SAILING_CD:
               this.icon = UIManager.getUISkin("state_sail");
               this.curCDColor = this.CDCOLOR2;
               this.setThreeStateShow(param1,Globalization.canSail,Globalization.noneSail,ModuleName.module_CaptainWin);
               break;
            case StateLib.ROOMBUILDING_CD:
               this.icon = UIManager.getUISkin("state_build");
               this.curCDColor = this.CDCOLOR;
               this.setBuildingStateShow(param1,Globalization.freeState,Globalization.canOpen,NoticeConst.ENTER_SAILBOAT,param2);
               break;
            case StateLib.PROTECT_CD:
               this.icon = UIManager.getUISkin("state_protect");
               this.curCDColor = this.CDCOLOR;
               this.setProtectStateShow(param1,Globalization.unProtect);
               break;
            case StateLib.ORDER_CD:
               this.icon = UIManager.getUISkin("state_order");
               this.curCDColor = this.CDCOLOR;
               this.content.text = param1.stateName;
               this.txt_cd.visible = false;
               this.btn_cd.visible = false;
               break;
            case StateLib.BATTLE_AREA_CD:
               this.icon = UIManager.getUISkin("state_battle_area");
               this.curCDColor = this.CDCOLOR2;
               this.setThreeStateShow(param1,Globalization.arenaCanBattle,Globalization.noneBattle,GameScene.GAMEARENA.toString());
               break;
            case StateLib.ACTIVESTATISTICS:
               this.icon = UIManager.getUISkin("state_activity");
               this.curCDColor = this.CDCOLOR;
               this.setTwoStateShow(param1,"",ModuleName.MODULE_SIGNINFO);
               break;
            case StateLib.REASOURCE_CD:
               this.icon = UIManager.getUISkin("state_resource");
               this.curCDColor = this.CDCOLOR2;
               this.setThreeStateShow(param1,Globalization.getString("UserStateModule.30"),Globalization.getString("UserStateModule.31"));
               break;
            case StateLib.REASOURCE_HOLD_CD:
               this.icon = UIManager.getUISkin("state_resource");
               this.curCDColor = this.CDCOLOR2;
               this.setTwoStateShow(param1,Globalization.getString("UserStateModule.34"),NoticeConst.ENTER_WORLDRES_SELF,false);
               break;
            case StateLib.NEWWORLD_REASOURCE_HOLD:
            case StateLib.NEWWORLD_REASOURCE_ROB:
               this.icon = UIManager.getUISkin("state_resource");
               this.curCDColor = this.CDCOLOR;
               this.content.text = param1.stateName;
               this.txt_cd.visible = false;
               this.btn_cd.visible = false;
         }
         this.icon && addChildAt(this.icon,0);
         this.content.x = this.icon.x + this.icon.width;
         this.resetPosition();
      }
      
      private function setProtectStateShow(param1:StateInfo, param2:String) : void
      {
         var _loc3_:Number = param1.cdOverTime - TimeManager.getInstance().getTime() / 1000;
         this.btn_cd.visible = false;
         if(_loc3_ <= 0)
         {
            this.content.text = param2;
            this.txt_cd.visible = false;
            this.timer.stop();
         }
         else
         {
            this.content.text = param1.stateName;
            this.setCDTime(_loc3_);
            this.txt_cd.visible = true;
            this.timer.start();
         }
      }
      
      private function setBuildingStateShow(param1:StateInfo, param2:String, param3:String, param4:String, param5:Boolean) : void
      {
         if(param5)
         {
            this.txt_cd.visible = false;
            this.btn_cd.visible = false;
            this.content.text = "<a href=\'event:module|" + param4 + "\'>" + param1.stateName + "</a>  ";
            this.content.textColor = param1.freeze ? this.FREEZECOLOR : this.NORMALCOLOR;
         }
         else if(param1.open)
         {
            this.setTwoStateShow(param1,param2,null);
         }
         else
         {
            this.content.textColor = this.NORMALCOLOR;
            this.content.text = param1.stateName + "  <a href=\'event:openBuilding\'><font color=\'#FF0000\'>" + param3 + "</font></a>";
            this.txt_cd.visible = false;
            this.btn_cd.visible = false;
         }
      }
      
      private function setTwoStateShow(param1:StateInfo, param2:String, param3:String = null, param4:Boolean = true) : void
      {
         var _loc5_:Number = param1.cdOverTime - TimeManager.getInstance().getTime() / 1000;
         var _loc6_:String = param3 ? "<a href=\'event:module|" + param3 + "\'>" + param1.stateName + "</a>  " : param1.stateName + "  ";
         if(!param1.freeze && _loc5_ <= 0)
         {
            this.timer.stop();
            this.txt_cd.text = "00:00:00";
            _loc6_ += param2;
            this.txt_cd.visible = false;
            this.btn_cd.visible = false;
            this.txt_cd.textColor = this.content.textColor = this.NORMALCOLOR;
         }
         else
         {
            this.timer.start();
            this.setCDTime(_loc5_);
            this.txt_cd.visible = true;
            this.btn_cd.visible = param4;
            this.txt_cd.textColor = this.content.textColor = param1.freeze ? this.FREEZECOLOR : this.curCDColor;
         }
         this.content.text = _loc6_;
      }
      
      private function setThreeStateShow(param1:StateInfo, param2:String, param3:String, param4:String = null) : void
      {
         var _loc5_:Number = param1.cdOverTime - TimeManager.getInstance().getTime() / 1000;
         var _loc6_:String = param4 ? "<a href=\'event:module|" + param4 + "\'>" + param1.stateName + "</a>  " : param1.stateName + "  ";
         if(!param1.freeze && _loc5_ <= 0)
         {
            this.timer.stop();
            _loc6_ += param2;
            this.txt_cd.text = "00:00:00";
            this.txt_cd.visible = false;
            this.btn_cd.visible = false;
            this.txt_cd.textColor = this.content.textColor = this.NORMALCOLOR;
         }
         else if(_loc5_ > 0)
         {
            this.timer.start();
            this.txt_cd.textColor = this.content.textColor = this.curCDColor;
            this.setCDTime(_loc5_);
            this.txt_cd.visible = true;
            this.btn_cd.visible = true;
         }
         else
         {
            this.timer.stop();
            this.txt_cd.text = "00:00:00";
            this.txt_cd.visible = false;
            this.btn_cd.visible = false;
            this.content.textColor = this.OVERCOLOR;
            _loc6_ = param4 ? "<a href=\'event:module|" + param4 + "\'>" + param3 + "</a>" : param3;
         }
         this.content.text = _loc6_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.timer.stop();
         this.timer.removeEventListener(TimerEvent.TIMER,this.timerChange);
         this.timer = null;
         this.stateData = null;
      }
   }
}

