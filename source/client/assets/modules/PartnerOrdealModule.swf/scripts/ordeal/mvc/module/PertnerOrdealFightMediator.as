package ordeal.mvc.module
{
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.battle.BattleModuleParams;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.skill.HeroSkillInfoADT;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import ordeal.mvc.control.PertnerOrdealFightCommand;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.MonsterData;
   import ordeal.mvc.data.PertnerOrdealGiftInfoADT;
   import ordeal.mvc.data.TrialLevelData;
   import ordeal.mvc.proxy.PertnerOrdealFightProxy;
   import ordeal.mvc.view.PartnerOrdealFightView;
   import ordeal.mvc.view.ui.formation.BossInfoMCOfTowerFight;
   import ordeal.mvc.view.ui.formation.FormationBattleSlot;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class PertnerOrdealFightMediator extends PirateMediator
   {
      
      public static const NAME:String = "ordeal.mvc.module.PertnerOrdealFightMediator";
      
      private var _data:Object;
      
      public function PertnerOrdealFightMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.View.showHander = this.onShowHandler;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PERTNERORDEAL_FIGHT_INIT,NoticeConst.SC_PERTNERORDEAL_FIGHT,NoticeConst.SC_PERTNERORDEAL_FORMATION_REFRESHHERO,NoticeConst.SC_PERTNERORDEAL_FIGHT_REFRESHLIST];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:BattleModuleParams = null;
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_PERTNERORDEAL_FIGHT_INIT:
               this.View.setState(_loc2_);
               this.initListData();
               this.initEvent();
               break;
            case NoticeConst.SC_PERTNERORDEAL_FIGHT:
               _loc3_ = new BattleModuleParams();
               _loc3_.battleString = _loc2_.fight_ret;
               _loc3_.isChallenged = true;
               sendNotification(NoticeConst.ENTER_BATTLE,_loc3_);
               sendNotification(NoticeConst.CS_PERTNERORDEAL_MAIN_INIT,{"isFight":true});
               break;
            case NoticeConst.SC_PERTNERORDEAL_FORMATION_REFRESHHERO:
               this.freshFormation(_loc2_);
               this.initListData();
               break;
            case NoticeConst.SC_PERTNERORDEAL_FIGHT_REFRESHLIST:
               this.initListData();
         }
      }
      
      private function initEvent() : void
      {
         var _loc2_:String = null;
         var _loc1_:Dictionary = this.View.formationView.formationComp.formationSlots;
         for(_loc2_ in _loc1_)
         {
            _loc1_[_loc2_].addEventListener(MouseEvent.CLICK,this.onClickSlotEvent);
         }
         this.View.formationView.btn_startBattle.addEventListener(MouseEvent.CLICK,this.onBattleHandler);
      }
      
      protected function onBattleHandler(param1:MouseEvent) : void
      {
         var _loc2_:MonsterData = this._data as MonsterData;
         var _loc3_:Dictionary = this.View.formationView.myFormationComp.formationSlots;
         var _loc4_:int = LevelInfo.getInstance().level;
         AppFacade.instance.sendNotification(NoticeConst.CS_PERTNERORDEAL_FIGHT,{
            "formation":_loc3_,
            "level":_loc4_,
            "monsterId":_loc2_.tollgate
         });
      }
      
      protected function onStartBattleEvent(param1:MouseEvent) : void
      {
      }
      
      protected function onClickSlotEvent(param1:MouseEvent) : void
      {
         var _loc2_:FormationBattleSlot = param1.currentTarget as FormationBattleSlot;
         var _loc3_:int = int(_loc2_.hero.hid);
         if(this.View.formationView.formationComp.bossInfoPane)
         {
            PopUpCenter.removePopUp(BossInfoMCOfTowerFight.NAME);
            this.View.formationView.formationComp.bossInfoPane = null;
         }
         this.View.formationView.formationComp.bossInfoPane = this.View.formationView.formationComp.bossInfoPane || new BossInfoMCOfTowerFight();
         var _loc4_:HeroSkillInfoADT = new HeroSkillInfoADT();
         _loc4_.htid = _loc3_;
         _loc4_.killSkill.id = uint(HeroDataUtil.indexHeroKillSkillInfoADT(_loc3_).id);
         _loc4_.nomalSkill.id = uint(HeroDataUtil.indexHeroNormalSkillInfoADT(_loc3_).id);
         var _loc5_:PertnerOrdealGiftInfoADT = new PertnerOrdealGiftInfoADT();
         _loc5_.ini(_loc3_,HeroDataUtil.getHeroLevel(_loc3_),null,null,null,0,false);
         var _loc6_:Array = [];
         if(_loc4_.nomalSkill.id != 0)
         {
            _loc6_.push(_loc4_.nomalSkill);
         }
         if(_loc4_.killSkill.id != 0)
         {
            _loc6_.push(_loc4_.killSkill);
         }
         this.View.formationView.formationComp.bossInfoPane.setData(_loc3_,HeroDataUtil.indexHeroNameBytid(_loc3_),HeroDataUtil.indexHeroLevel(_loc3_),HeroDataUtil.indexHeroDesc(_loc3_),_loc6_,HeroDataUtil.indexHeroDevilApple(_loc3_),_loc5_);
         PopUpCenter.addPopUp(BossInfoMCOfTowerFight.NAME,this.View.formationView.formationComp.bossInfoPane,true);
      }
      
      private function initListData() : void
      {
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:TrialLevelData = null;
         var _loc8_:Array = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc1_:Dictionary = this.View.formationView.myFormationComp.formationSlots;
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         var _loc4_:Array = [];
         for(_loc5_ in _loc1_)
         {
            if(_loc1_[_loc5_].hero != null)
            {
               _loc2_.push(_loc1_[_loc5_].hero);
               _loc4_.push(0);
            }
         }
         _loc6_ = LevelInfo.getInstance().level;
         _loc7_ = LevelInfo.getInstance().pertnerData.trialLevels[_loc6_];
         _loc8_ = _loc7_.heros;
         _loc9_ = MainData.getInstance().groupData.list;
         _loc10_ = int(_loc8_.length);
         _loc11_ = int(_loc9_.length);
         _loc12_ = 0;
         while(_loc12_ < _loc10_)
         {
            _loc13_ = 0;
            while(_loc13_ < _loc11_)
            {
               if((_loc9_[_loc13_] as HeroDetailData).hid == _loc8_[_loc12_])
               {
                  _loc2_.push(_loc9_[_loc13_]);
                  _loc4_.push(1);
               }
               _loc13_++;
            }
            _loc12_++;
         }
         this.View.heroListSprite.clearIcon(_loc2_,_loc4_);
      }
      
      private function freshFormation(param1:Object) : void
      {
         var _loc6_:String = null;
         var _loc2_:HeroDetailData = param1.hero;
         var _loc3_:Dictionary = this.View.formationView.myFormationComp.formationSlots;
         var _loc4_:Array = [];
         var _loc5_:int = 0;
         for(_loc6_ in _loc3_)
         {
            if(_loc3_[_loc6_].hero != null)
            {
               _loc5_++;
            }
         }
         if(_loc5_ > 2)
         {
            for(_loc6_ in _loc3_)
            {
               if(_loc3_[_loc6_].hero != null && _loc3_[_loc6_].hero.hid == _loc2_.hid)
               {
                  (_loc3_[_loc6_] as FormationBattleSlot).clearInfo();
               }
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pertnerOrdeal.12"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new PertnerOrdealFightProxy());
         facade.registerCommand(NoticeConst.CS_PERTNERORDEAL_FIGHT,PertnerOrdealFightCommand);
         facade.registerCommand(NoticeConst.CS_PERTNERORDEAL_FIGHT_INIT,PertnerOrdealFightCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_PERTNERORDEAL_FIGHT);
         facade.removeCommand(NoticeConst.CS_PERTNERORDEAL_FIGHT_INIT);
         facade.removeProxy(PertnerOrdealFightProxy.NAME);
      }
      
      protected function onShowHandler(param1:Object) : void
      {
         this._data = param1;
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         this.View.setData(this._data);
         sendNotification(NoticeConst.CS_PERTNERORDEAL_FIGHT_INIT);
      }
      
      private function get View() : PartnerOrdealFightView
      {
         return getViewComponent() as PartnerOrdealFightView;
      }
   }
}

