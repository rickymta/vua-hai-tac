package pushtowerfight.mediator
{
   import game.data.PirateMediator;
   import game.data.group.HeroDataUtil;
   import game.data.skill.HeroSkillInfoADT;
   import game.modules.seeObjectInfo.command.OtherHeroGiftInfoADT;
   import pushtowerfight.view.formation.PushPowerBossInfoPane;
   
   public class PushPowerBossInfoPaneMediator extends PirateMediator
   {
      
      public static var NAME:String = "PushPowerBossInfoPaneMediator";
      
      private var _ui:PushPowerBossInfoPane;
      
      public function PushPowerBossInfoPaneMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._ui = param2 as PushPowerBossInfoPane;
         this._ui.showHander = this.showHander;
      }
      
      private function showHander(param1:Object) : void
      {
         var _loc2_:int = param1 as int;
         var _loc3_:HeroSkillInfoADT = new HeroSkillInfoADT();
         _loc3_.htid = _loc2_;
         var _loc4_:OtherHeroGiftInfoADT = new OtherHeroGiftInfoADT();
         _loc4_.ini(_loc2_,HeroDataUtil.getHeroLevel(_loc2_),0);
         var _loc5_:Array = [];
         if(_loc3_.nomalSkill.id != 0)
         {
            _loc5_.push(_loc3_.nomalSkill);
         }
         if(_loc3_.killSkill.id != 0)
         {
            _loc5_.push(_loc3_.killSkill);
         }
         var _loc6_:int = int(HeroDataUtil.indexHeroLevel(_loc2_));
         if(_loc6_ > 0)
         {
            _loc6_ = 100;
         }
         this._ui.setData(_loc2_,HeroDataUtil.indexHeroNameBytid(_loc2_),_loc6_,HeroDataUtil.indexHeroDesc(_loc2_),_loc5_,HeroDataUtil.indexHeroDevilApple(_loc2_),_loc4_);
      }
   }
}

