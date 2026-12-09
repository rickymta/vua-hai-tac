package partner.mvc.view
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.group.HeroDataUtil;
   import game.data.group.TrainingHeroData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import partner.mvc.mc.HeroTrainingPositionMC;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class HeroTrainingPosition extends UISprite
   {
      
      public static const STATE_OPEN_NONE:int = 1;
      
      public static const STATE_TRAINOVER_PERSON:int = 2;
      
      public static const STATE_UNOPEN:int = 3;
      
      public static const STATE_TRAINING_PERSON:int = 4;
      
      public static const CLICK_OVER:String = "click_trainOver";
      
      public static const CLICK_TRAIN:String = "click_startTrain";
      
      public static const CLICK_UPDATE:String = "click_updateTrain";
      
      public static const CLICK_OPEN:String = "click_openTrainSlot";
      
      private var mc:HeroTrainingPositionMC;
      
      private var timer:Timer;
      
      private var overTime:int;
      
      private var heroID:int;
      
      private var _trainHeroData:TrainingHeroData;
      
      private var _state:uint;
      
      private var comp_mc:UISkin;
      
      public function HeroTrainingPosition()
      {
         super();
         this.mc = new HeroTrainingPositionMC();
         addChild(this.mc);
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.timerChange_Handler);
         this.mc.btn_openPos.addEventListener(MouseEvent.CLICK,this.openTrainingPosition_Handler);
         this.mc.btn_cancel.addEventListener(MouseEvent.CLICK,this.cancelTraining_Handler);
         this.mc.btn_change.addEventListener(MouseEvent.CLICK,this.changeTrain_Handler);
         this.mc.btn_train.addEventListener(MouseEvent.CLICK,this.train_Handler);
         this.mc.btn_change.setToolTip(Globalization.getString("trainHero.64"));
         this.comp_mc = UIManager.getUISkin("comp_bj");
         addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      }
      
      private function train_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(CLICK_UPDATE,false,false,this.heroID.toString()));
      }
      
      private function changeTrain_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(CLICK_UPDATE,false,false,this.heroID.toString()));
      }
      
      private function timerChange_Handler(param1:TimerEvent) : void
      {
         var _loc2_:int = this.overTime - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ <= 0)
         {
            this.timer.stop();
            this.mc.txt_leftTime.text = "00:00:00";
            return;
         }
         this.mc.txt_leftTime.text = CountTimer.formatTime(_loc2_,CountTimer.showType_hour_minutes_seconds);
      }
      
      private function openTrainingPosition_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(CLICK_OPEN));
      }
      
      private function cancelTraining_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(CLICK_OVER,false,false,this.heroID.toString()));
      }
      
      public function setData(param1:TrainingHeroData, param2:Boolean = false) : void
      {
         var nextLvNeedExp:int;
         var mc_effect:MovieClip = null;
         var heroDt:TrainingHeroData = param1;
         var showMC:Boolean = param2;
         if(!heroDt)
         {
            return;
         }
         this._trainHeroData = heroDt;
         this._trainHeroData.heroData.bindSetter("exp",this.expChangeHandler);
         this.heroID = heroDt.id;
         this.mc.txt_lv.text = "Lv." + heroDt.heroData.level.toString();
         this.mc.txt_name.text = heroDt.heroData.name;
         this.mc.txt_name.textColor = HeroDataUtil.indexHeroNameColor(heroDt.heroData.htid);
         this.mc.txt_notice.x = this.mc.txt_name.x + this.mc.txt_name.textWidth + 10;
         this.mc.txt_trainTime.text = StringUtil.substitute(Globalization.getString("trainHero.73"),heroDt.train_last_time / 3600);
         this.mc.txt_trainModel.text = heroDt.getCurTrainModelName();
         if(showMC)
         {
            mc_effect = AssetManager.getMc("Rapid_MC");
            mc_effect.x = 78;
            mc_effect.y = 70;
            mc_effect.addFrameScript(mc_effect.totalFrames - 1,function over():void
            {
               mc_effect.stop();
               mc_effect.parent && mc_effect.parent.removeChild(mc_effect);
            });
            this.mc.addChild(mc_effect);
         }
         nextLvNeedExp = int(UpgradeManager.instance.getNeedExpBylevel(HeroDataUtil.getHeroExpListid(heroDt.heroData.htid),heroDt.heroData.level + 1));
         this.expChangeHandler(heroDt.heroData.exp);
         if(heroDt.isTrainOver())
         {
            this.setTrainingPositionState(STATE_TRAINOVER_PERSON);
            this.mc.txt_getExp.text = heroDt.getTrainOverHeroGetExp().toString();
         }
         else
         {
            this.setTrainingPositionState(STATE_TRAINING_PERSON);
            this.overTime = heroDt.train_end_time;
            this.timerChange_Handler(null);
            this.timer.reset();
            this.timer.start();
         }
         this.mc.head.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(heroDt.heroData.htid)));
      }
      
      private function expChangeHandler(param1:Object) : void
      {
         var _loc2_:int = int(UpgradeManager.instance.getNeedExpBylevel(HeroDataUtil.getHeroExpListid(this._trainHeroData.heroData.htid),this._trainHeroData.heroData.level + 1));
         this.mc.txt_lv.text = "Lv." + this._trainHeroData.heroData.level.toString();
         this.mc.txt_exp.text = "EXP " + this._trainHeroData.heroData.exp + "/" + _loc2_;
         this.mc.bar.updateProgressByVal(this._trainHeroData.heroData.exp,_loc2_);
      }
      
      public function setTrainingPositionState(param1:uint) : void
      {
         this.mc.openMC.visible = false;
         this.mc.label_trainNotice.visible = false;
         this.mc.btn_openPos.visible = false;
         this.timer.stop();
         this._state = param1;
         switch(param1)
         {
            case STATE_OPEN_NONE:
               this.mc.label_trainNotice.visible = true;
               break;
            case STATE_TRAINOVER_PERSON:
               this.mc.openMC.visible = true;
               this.mc.label_getExp.visible = true;
               this.mc.txt_notice.visible = true;
               this.mc.openMC.addChild(this.comp_mc);
               this.mc.txt_getExp.visible = true;
               this.mc.label_leftTime.visible = false;
               this.mc.txt_leftTime.visible = false;
               this.mc.btn_train.visible = true;
               this.mc.btn_change.visible = false;
               break;
            case STATE_UNOPEN:
               this.mc.btn_openPos.visible = true;
               break;
            case STATE_TRAINING_PERSON:
               this.mc.openMC.visible = true;
               this.mc.label_getExp.visible = false;
               this.mc.txt_notice.visible = false;
               this.comp_mc.parent && this.mc.openMC.removeChild(this.comp_mc);
               this.mc.txt_getExp.visible = false;
               this.mc.label_leftTime.visible = true;
               this.mc.txt_leftTime.visible = true;
               this.mc.btn_train.visible = false;
               this.mc.btn_change.visible = true;
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.mc.overbg.visible = false;
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         if(this._state != STATE_UNOPEN)
         {
            this.mc.overbg.visible = true;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.timer.stop();
         this.timer.removeEventListener(TimerEvent.TIMER,this.timerChange_Handler);
         this.timer = null;
         this._trainHeroData && this._trainHeroData.heroData.unBindSetter("exp",this.expChangeHandler);
      }
      
      public function resetInfo() : void
      {
         this.timer.stop();
         this.timer.reset();
         this._trainHeroData && this._trainHeroData.heroData.unBindSetter("exp",this.expChangeHandler);
      }
      
      override public function set filters(param1:Array) : void
      {
         this.mc.filters = param1;
      }
   }
}

