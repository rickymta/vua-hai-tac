package activity.view.activityItem
{
   import activity.view.mc.GuildDefend.GuildDefendAutoJoin;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.modules.activity.view.win.guildDefend.GuildDefendChallengeInfo;
   import game.modules.guildClub.FeastUtil;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.mvc.module.ModuleUtil;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.categoryActivity.GuildDefendActi;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class GuildDefendItem extends BaseActicityItem
   {
      
      private var _viewTime:Button;
      
      private var _challengeInfo:Button;
      
      private var _introBtn:Button;
      
      private var _viewRewardBtn:SimpleButton;
      
      private var _jionFightSetBtn:Button;
      
      private var _guildDefendJoin:GuildDefendAutoJoin;
      
      private var isCanSetAutoFight:Boolean = false;
      
      private var endTime:Number;
      
      private var startTime:Number;
      
      public function GuildDefendItem(param1:Activity)
      {
         var _loc6_:Array = null;
         var _loc7_:ColorMatrixFilter = null;
         super(param1);
         this._viewTime = new Button(Globalization.getString("activity.122"),null,90);
         this.addChild(this._viewTime);
         this._viewTime.x = -62;
         this._viewTime.addEventListener(MouseEvent.CLICK,this.viewTimeHandler);
         this._challengeInfo = new Button(Globalization.getString("activity.123"),null,90);
         this._challengeInfo.x = 32;
         this.addChild(this._challengeInfo);
         this._challengeInfo.addEventListener(MouseEvent.CLICK,this.challengeInfoHandler);
         this._introBtn = new Button(Globalization.shuoming,null,90);
         this._introBtn.x = 125;
         this.addChild(this._introBtn);
         this._introBtn.addEventListener(MouseEvent.CLICK,onClickIntroBtn);
         this._viewRewardBtn = AssetManager.getObject("ViewKingPrizeBtn") as SimpleButton;
         this._viewRewardBtn.x = 360;
         this._viewRewardBtn.y = 10;
         this.addChild(this._viewRewardBtn);
         this._viewRewardBtn.addEventListener(MouseEvent.CLICK,this.viewPrizeHandler);
         this._jionFightSetBtn = new Button(Globalization.getString("activity.11"),null,90);
         this._jionFightSetBtn.x = 219;
         var _loc2_:Number = Number(MainData.getInstance().guildData.join_guild_time);
         var _loc3_:Number = Number(TimeManager.getInstance().getTime());
         var _loc4_:Number = 86400000;
         var _loc5_:Boolean = _loc3_ - _loc2_ > 86400000 * 3;
         if(!_loc5_)
         {
            _loc6_ = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
            _loc7_ = new ColorMatrixFilter(_loc6_);
            this._jionFightSetBtn.filters = [_loc7_];
            this._jionFightSetBtn.setToolTip("","rightBottom");
            this._jionFightSetBtn.setTipText(Globalization.getString("guildDefendActivity.4"));
         }
         else
         {
            this._jionFightSetBtn.addEventListener(MouseEvent.CLICK,this.jionFightSetBtnHandler);
         }
         this._guildDefendJoin = new GuildDefendAutoJoin();
      }
      
      public static function formatTime(param1:Number, param2:String) : String
      {
         var _loc8_:String = null;
         var _loc3_:String = Globalization.getString("arena.50");
         var _loc4_:String = Globalization.getString("arena.51");
         var _loc5_:String = (param1 / 3600 >> 0).toString();
         if(_loc5_.length < 2)
         {
            _loc5_ = "0" + _loc5_;
         }
         param1 -= (param1 / 3600 >> 0) * 3600;
         var _loc6_:String = (param1 / 60 >> 0).toString();
         if(_loc6_.length < 2)
         {
            _loc6_ = "0" + _loc6_;
         }
         var _loc7_:String = (param1 % 60 >> 0).toString();
         if(_loc7_.length < 2 && param2 != "showType_seconds")
         {
            _loc7_ = "0" + _loc7_;
         }
         switch(param2)
         {
            case "showType_hour_minutes_seconds":
               _loc8_ = _loc5_ + ":" + _loc6_ + ":" + _loc7_;
               break;
            case "showType_minutes_seconds":
               _loc8_ = _loc6_ + _loc3_ + _loc7_ + _loc4_;
               break;
            case "showType_seconds":
               _loc8_ = _loc7_;
         }
         return _loc8_;
      }
      
      public function set autoJoin(param1:Object) : void
      {
         this.isCanSetAutoFight = Boolean(param1.data.canChange);
         this.endTime = param1.data.endTime;
         this.startTime = param1.data.startTime;
         var _loc2_:int = int(param1.data.isAutoAttend);
         if(param1.win)
         {
            if(this.isCanSetAutoFight)
            {
               PopUpCenter.addPopUp(GuildDefendAutoJoin.NAME,this._guildDefendJoin,true,true);
            }
            else
            {
               this.noChangeState();
            }
         }
         else if(param1.auto)
         {
            this._guildDefendJoin.canSetAuto = this.isCanSetAutoFight;
         }
         if(_loc2_ == 1)
         {
            this._jionFightSetBtn.text = Globalization.yishezhi;
         }
         else
         {
            this._jionFightSetBtn.text = Globalization.shezhizidong;
         }
         this._guildDefendJoin.setBossBot(_loc2_);
      }
      
      private function jionFightSetBtnHandler(param1:MouseEvent = null) : void
      {
         var _loc6_:String = null;
         var _loc2_:XML = XmlManager.getXml("guildboss");
         var _loc3_:int = int(_loc2_.guildboss.@vipLimit);
         var _loc4_:int = int(_loc2_.guildboss.@timeLimit);
         var _loc5_:Number = Number(TimeManager.getInstance().getTime());
         if(MainData.getInstance().userData.vip <= _loc3_ - 1)
         {
            _loc6_ = StringUtil.substitute(Globalization.getString("guildDefendActivity.2"),_loc3_ + "");
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc6_,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_DEFEND_INIT,{"openWin":true});
      }
      
      private function noChangeState() : void
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc1_:XML = XmlManager.getXml("guildboss");
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:int = int(_loc1_.guildboss.@timeLimit);
         var _loc4_:Number = this.endTime * 1000 + _loc3_ * 60 * 1000 - _loc2_;
         if(_loc2_ < this.endTime * 1000 && _loc2_ > this.startTime * 1000)
         {
            _loc5_ = Globalization.getString("guildDefendActivity.1");
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc5_,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else if(_loc4_ > 0)
         {
            _loc5_ = Globalization.getString("guildDefendActivity.5");
            _loc5_ = _loc6_ = StringUtil.substitute(_loc5_,formatTime(_loc4_ / 1000,"showType_minutes_seconds"));
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc5_,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function viewTimeHandler(param1:MouseEvent) : void
      {
         var tips:String = null;
         var dt:Date = null;
         var hour:String = null;
         var minutes:String = null;
         var timeStr:String = null;
         var event:MouseEvent = param1;
         tips = "";
         var startTime:Number = Number(MainData.getInstance().guildData.guildboss_starttime);
         var endTime:Number = startTime + GuildDefendActi.activityTime;
         if(FeastUtil.isSetWillStart(endTime / 1000))
         {
            dt = new Date(startTime);
            hour = dt.hours + "";
            minutes = dt.minutes + "";
            if(hour.length < 2)
            {
               hour = "0" + hour;
            }
            if(minutes.length < 2)
            {
               minutes = "0" + minutes;
            }
            timeStr = hour + ":" + minutes;
            tips = StringUtil.substitute(Globalization.getString("Globalization.411"),timeStr);
            PopUpCenter.confirmWin2(tips,null,function():void
            {
               AppFacade.instance.sendNotification(NoticeConst.CHAT_SENDMSG,{
                  "msg":tips,
                  "channel":"channelGuild"
               });
            },Globalization.getString("guide.6"),Globalization.getString("Globalization.412"),true);
         }
         else if(FeastUtil.isAlreadyFeast(endTime / 1000))
         {
            tips = Globalization.getString("Globalization.423");
            PopUpCenter.alertWin(tips,null,null,true);
         }
         else
         {
            tips = Globalization.getString("Globalization.409");
            if(MainData.getInstance().guildData.role_type != 0)
            {
               PopUpCenter.confirmWin2(tips,null,function():void
               {
                  if(GameScene.getCurrentScene() != GameScene.CLUB)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.ENTER_CLUB);
                  }
                  else
                  {
                     ModuleUtil.closeModules([ModuleName.MODULE_ACTIVITY]);
                  }
               },Globalization.getString("Gl.161"),Globalization.getString("Globalization.410"),true);
            }
            else
            {
               PopUpCenter.alertWin(tips,null,null,true);
            }
         }
      }
      
      private function challengeInfoHandler(param1:MouseEvent) : void
      {
         var _loc2_:GuildDefendChallengeInfo = new GuildDefendChallengeInfo();
         PopUpCenter.addPopUp(GuildDefendChallengeInfo.NAME,_loc2_,true,true);
      }
      
      private function viewPrizeHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.GUILD_DEFEND_PRIZE_MODULE,ModuleParams.act_Open,0,true,true));
      }
      
      override public function showBtns() : void
      {
         this.addChild(this._viewTime);
         this.addChild(this._challengeInfo);
         this.addChild(this._introBtn);
         this.addChild(this._viewRewardBtn);
         this.addChild(this._jionFightSetBtn);
      }
      
      override public function get diffX() : int
      {
         return 410;
      }
   }
}

