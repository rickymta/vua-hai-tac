package application.view.battleResult
{
   import application.model.BattleDataProxy;
   import game.data.group.HeroDataUtil;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import model.HeroBattleRewardData;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class PartnertrialResultPanel extends BattleResultPanel
   {
      
      public var getRewardBtn:Button;
      
      public var getDoubleRewardBtn:Button;
      
      private var battleHeroImg:BattleResultHeroImgList;
      
      private var heroList:Vector.<HeroBattleRewardData>;
      
      public function PartnertrialResultPanel()
      {
         super();
         this.battleHeroImg = new BattleResultHeroImgList();
         this.battleHeroImg.x = 20;
         this.battleHeroImg.y = 75;
         addChild(this.battleHeroImg);
         super.battleHero.visible = true;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         super.battleHero.visible = true;
         super.teamBPrestigeInfo.visible = false;
         super._secondLineSkin.visible = false;
         super.teamPrestigeValue.visible = false;
         this.updateResultWinInfo();
      }
      
      public function updateResultWinInfo() : void
      {
         var pointId:String = null;
         var monsterId:String = null;
         var teamId:String = null;
         var desStr:String = null;
         var desLb:Label = null;
         var dataModel:BattleDataProxy = Facade.getInstance().retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(dataModel) && Boolean(dataModel.gameResult))
         {
            this.fightHeroInfo(dataModel.gameResult.data.team1.arrHero,dataModel.gameResult.data.reward.team1);
            this.battleHeroImg.refresh(this.heroList,false,true);
            if(dataModel.gameResult.isWin)
            {
               pointId = dataModel.gameResult.data.reward.checkpoint_id;
               monsterId = dataModel.gameResult.data.reward.monsterid;
               teamId = XmlManager.pertner_team.children().(@sort == pointId && @tollgate == monsterId).attribute("killStateId");
               if(teamId != "")
               {
                  desStr = XmlManager.pertner_state.children().(@id == teamId).attribute("effectDescribe");
                  desLb = new Label(desStr,TextFormatLib.format_0xffed89_14px);
                  desLb.width = 340;
                  desLb.wordWrap = true;
                  desLb.y = 310;
                  desLb.x = 30;
                  addChild(desLb);
               }
            }
         }
      }
      
      private function fightHeroInfo(param1:Array, param2:Array) : void
      {
         var _loc5_:HeroBattleRewardData = null;
         var _loc6_:uint = 0;
         var _loc7_:String = null;
         var _loc8_:HeroBattleRewardData = null;
         var _loc9_:HeroBattleRewardData = null;
         var _loc3_:Array = param1;
         var _loc4_:Array = param2;
         if(_loc3_)
         {
            this.heroList = new Vector.<HeroBattleRewardData>();
            _loc6_ = 0;
            for(_loc7_ in _loc3_)
            {
               _loc3_[_loc7_].currHp = param2[_loc7_].hp;
               _loc3_[_loc7_].currRage = param2[_loc7_].rage;
               _loc8_ = new HeroBattleRewardData(_loc3_[_loc7_]);
               this.heroList.push(_loc8_);
               if(HeroDataUtil.isRoleHero(_loc8_.tid))
               {
                  _loc5_ = _loc8_;
                  _loc6_ = this.heroList.length - 1;
               }
            }
            if(_loc5_ != null)
            {
               _loc9_ = this.heroList[0];
               this.heroList[0] = _loc5_;
               this.heroList[_loc6_] = _loc9_;
            }
         }
      }
   }
}

