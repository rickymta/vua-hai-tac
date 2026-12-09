package application.view
{
   import application.view.battleInfo.HeroPropertyPanel.property.HeroInfoModule;
   import application.view.battleInfo.HeroPropertyPanel.property.HeroInfoWinInnerControler;
   import flash.utils.Dictionary;
   import game.data.PirateMediator;
   import model.PlayerModel;
   
   public class HeroInfoMediator extends PirateMediator
   {
      
      public static const NAME:String = "battle.application.view.HeroInfoMediator";
      
      private var _ui:HeroInfoModule;
      
      private var infoControler:HeroInfoWinInnerControler;
      
      private var teamList:Array;
      
      private var playerDic:Dictionary;
      
      public function HeroInfoMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._ui = param1 as HeroInfoModule;
         this.infoControler = new HeroInfoWinInnerControler();
         this.infoControler.findPlayerModel = this.findPlayerModel;
         this.infoControler.findTeamList = this.findTeamList;
         this.infoControler.showAngryPoint = false;
         this._ui.showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:PlayerModel = null;
         this.teamList = [];
         this.playerDic = new Dictionary();
         for each(_loc2_ in param1)
         {
            _loc3_ = new PlayerModel();
            _loc3_.id = _loc2_.id;
            _loc3_.modelid = _loc2_.modelid;
            _loc3_.level = _loc2_.level;
            _loc3_.name = _loc2_.name;
            _loc3_.currentHP = _loc2_.currentHP;
            _loc3_.maxHP = _loc2_.maxHP;
            _loc3_.currentAngryPoint = _loc2_.currentAngryPoint;
            _loc3_.maxAngryPoint = _loc2_.maxAngryPoint;
            _loc3_.attackSkill = _loc2_.attackSkill;
            _loc3_.rageSkill = _loc2_.rageSkill;
            _loc3_.daimonApple = _loc2_.daimonApple ? _loc2_.daimonApple : [];
            _loc3_.equipInfo = _loc2_.equipInfo ? _loc2_.equipInfo : {};
            _loc3_.treasures = _loc2_.treasures ? _loc2_.treasures : [];
            this.playerDic[_loc3_.id] = _loc3_;
            this.teamList.push(_loc3_.id);
         }
         this._ui.initInnerControler(this.infoControler);
      }
      
      private function findTeamList(param1:int = 2) : Array
      {
         return this.teamList;
      }
      
      private function findPlayerModel(param1:int) : PlayerModel
      {
         return this.playerDic[param1];
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this.infoControler.findPlayerModel = null;
         this.infoControler.findTeamList = null;
         this.infoControler = null;
         this._ui.showHander = null;
         this._ui = null;
      }
   }
}

