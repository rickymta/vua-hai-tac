package application.view.battleResult
{
   import application.model.BattleDataProxy;
   import application.model.BattleItemFactory;
   import game.data.group.HeroDataUtil;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import mmo.ui.control.button.Button;
   import model.HeroBattleRewardData;
   import org.puremvc.as3.patterns.facade.Facade;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class TwelveMountainResultPanel extends BattleResultPanel
   {
      
      public var getRewardBtn:Button;
      
      public var getDoubleRewardBtn:Button;
      
      private var battleHeroImg:BattleResultHeroImgList;
      
      private var heroList:Vector.<HeroBattleRewardData>;
      
      public function TwelveMountainResultPanel()
      {
         super();
         this.battleHeroImg = new BattleResultHeroImgList();
         this.battleHeroImg.x = 20;
         this.battleHeroImg.y = 75;
         addChild(this.battleHeroImg);
         this.getRewardBtn = new Button(Globalization.getString("Gl.77"),null,73,UIManager.getMultiUISkin("button_big"));
         this.getRewardBtn.y = 365;
         addChild(this.getRewardBtn);
         super.battleHero.visible = true;
         this.getDoubleRewardBtn = new Button(Globalization.getString("hireHero.5"),null,73,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.getDoubleRewardBtn.y = 365;
         addChild(this.getDoubleRewardBtn);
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
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:game.items.framework.items.Item = null;
         var _loc1_:BattleDataProxy = Facade.getInstance().retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(_loc1_) && Boolean(_loc1_.gameResult))
         {
            this.fightHeroInfo(_loc1_.gameResult.data.team1.arrHero,_loc1_.gameResult.data.reward.team1);
            this.battleHeroImg.refresh(this.heroList,false,true);
            if(_loc1_.gameResult.isWin)
            {
               if(super.gainEquip != null)
               {
                  if(Boolean(_loc1_.gameResult.data.reward.dropid.common) && _loc1_.gameResult.data.reward.dropid.common.length > 0)
                  {
                     _loc2_ = int(_loc1_.gameResult.data.reward.dropid.common.length);
                     _loc3_ = 0;
                     while(_loc3_ < _loc2_)
                     {
                        _loc4_ = BattleItemFactory.creatItem(_loc1_.gameResult.data.reward.dropid.common[_loc3_],false,false);
                        super.gainEquip.addItem(_loc4_);
                        _loc3_++;
                     }
                  }
               }
            }
         }
         if(SourceManager.record)
         {
            this.getRewardBtn.enabled = false;
            this.getDoubleRewardBtn.enabled = false;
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

