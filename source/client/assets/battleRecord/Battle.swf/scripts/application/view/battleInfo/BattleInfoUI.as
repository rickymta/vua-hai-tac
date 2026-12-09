package application.view.battleInfo
{
   import application.model.BattleDataProxy;
   import application.view.battleInfo.HeroPropertyPanel.property.ArmyInfoWindow;
   import application.view.battleInfo.HeroPropertyPanel.property.HeroInfoWindow;
   import application.view.battleInfo.HeroPropertyPanel.property.KaPaiInfoWindow;
   import application.view.battleInfo.formation.BattleFormation;
   import application.view.battleInfo.formation.BattleFormationGrid;
   import application.view.components.BattleButton;
   import battleConfig.BattleConfiger;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import game.data.formation.FormationData;
   import game.data.formation.FormationManager;
   import game.mvc.AppFacade;
   import mmo.Config;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import model.GameResultModel;
   import model.PlayerListModel;
   import mx.binding.utils.ChangeWatcher;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class BattleInfoUI extends UISprite
   {
      
      private var _formationOfGamePlayer:BattleFormation;
      
      private var _formationOfArmy:BattleFormation;
      
      private var info:PopUpWindow;
      
      private var roundWatcher:ChangeWatcher;
      
      public var roundLabel:Label;
      
      private var playerTeamName:Label;
      
      private var armyTeamName:Label;
      
      private var seePlayerDetailInfo:BattleButton;
      
      private var seeArmyDetailInfo:BattleButton;
      
      private var vsImg:Bitmap;
      
      private var windowName:String;
      
      public function BattleInfoUI()
      {
         super();
      }
      
      public function show() : void
      {
         this.createFormationUI();
         this.updateFormation();
         if(this.formationOfArmy != null && this.formationOfGamePlayer != null)
         {
            this.formationOfArmy.showBoxID();
            this.formationOfGamePlayer.showBoxID();
         }
         else
         {
            Config.clientDebug && PopUpCenter.alertWin("阵型获取失败!");
         }
         this.addTeamUI();
      }
      
      public function refresh() : void
      {
         if(this.vsImg)
         {
            this.vsImg.x = Core.stgW * 0.293;
         }
         if(this.formationOfArmy)
         {
            this.formationOfArmy.x = this.vsImg.x + 789 * (Core.stgW / 1260);
         }
         if(this.armyTeamName)
         {
            this.armyTeamName.x = this.vsImg.x + 326;
         }
         if(this.roundLabel)
         {
            this.roundLabel.x = this.vsImg.x + 247;
            this.roundLabel.text = "00";
         }
         if(this.seePlayerDetailInfo)
         {
            this.seePlayerDetailInfo.x = this.vsImg.x - this.seePlayerDetailInfo.width - 10;
            this.seePlayerDetailInfo.y = this.vsImg.y + 20;
         }
         if(this.seeArmyDetailInfo)
         {
            this.seeArmyDetailInfo.x = this.vsImg.x + this.vsImg.width + 10;
            this.seeArmyDetailInfo.y = this.vsImg.y + 20;
         }
         if(this.playerTeamName)
         {
            this.playerTeamName.x = this.vsImg.x + 15;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removeHeroInfoWindow();
      }
      
      private function createFormationUI() : void
      {
         var formationData:FormationData = null;
         var fid:uint = 0;
         fid = PlayerListModel.instance.teamAFormationID;
         if(fid > 0)
         {
            try
            {
               formationData = FormationManager.getFormationBaseInfoByID(fid);
            }
            catch(e:*)
            {
               Config.clientDebug && PopUpCenter.alertWin("BattleInfoUI::132 line 找不到阵型:" + fid);
               return;
            }
            if(formationData)
            {
               if(!this.formationOfGamePlayer)
               {
                  this._formationOfGamePlayer = new BattleFormation(formationData.name,BattleFormation.RIGHT);
               }
               this.formationOfGamePlayer.x = 20;
               this.formationOfGamePlayer.y = 17;
               if(!this.formationOfGamePlayer.parent)
               {
                  this.addChild(this.formationOfGamePlayer);
               }
               try
               {
                  formationData = FormationManager.getFormationBaseInfoByID(PlayerListModel.instance.teamBFormationID);
               }
               catch(e:*)
               {
                  Config.clientDebug && PopUpCenter.alertWin("BattleInfoUI::156 line 阵型获取失败:" + PlayerListModel.instance.teamBFormationID);
                  return;
               }
               if(formationData == null)
               {
                  Config.clientDebug && PopUpCenter.alertWin("BattleInfoUI::217 line 阵型获取失败:" + PlayerListModel.instance.teamBFormationID);
                  return;
               }
               if(!this.formationOfArmy)
               {
                  this._formationOfArmy = new BattleFormation(formationData.name,BattleFormation.LEFT);
               }
               this.formationOfArmy.x = Core.stgW - this.formationOfArmy.width + 20;
               this.formationOfArmy.y = 17;
               if(!this.formationOfArmy.parent)
               {
                  this.addChild(this.formationOfArmy);
               }
            }
         }
         else
         {
            if(!this.formationOfGamePlayer)
            {
               this._formationOfGamePlayer = new BattleFormation("",BattleFormation.RIGHT);
            }
            this.formationOfGamePlayer.x = 20;
            this.formationOfGamePlayer.y = 17;
            if(!this.formationOfGamePlayer.parent)
            {
               this.addChild(this.formationOfGamePlayer);
            }
            if(!this.formationOfArmy)
            {
               this._formationOfArmy = new BattleFormation("",BattleFormation.LEFT);
            }
            this.formationOfArmy.x = Core.stgW - this.formationOfArmy.width + 20;
            this.formationOfArmy.y = 17;
            if(!this.formationOfArmy.parent)
            {
               this.addChild(this.formationOfArmy);
            }
         }
      }
      
      private function updateFormation() : void
      {
         var formationData:FormationData = null;
         var openList:Array = null;
         var num:uint = 0;
         var grid:BattleFormationGrid = null;
         var i:uint = 0;
         var fid:uint = PlayerListModel.instance.teamAFormationID;
         try
         {
            formationData = FormationManager.getFormationBaseInfoByID(fid);
         }
         catch(e:*)
         {
            return;
         }
         if(formationData)
         {
            openList = formationData.openSort;
            if(Boolean(openList) && Boolean(openList.length))
            {
               num = openList.length;
               i = 0;
               while(i < num)
               {
                  grid = this.formationOfGamePlayer.indexGridByid(int(openList[i]));
                  if(grid)
                  {
                     grid.backGroundToActiveState();
                  }
                  grid = this.formationOfArmy.indexGridByid(int(openList[i]));
                  if(grid)
                  {
                     grid.backGroundToActiveState();
                  }
                  i++;
               }
            }
         }
      }
      
      private function addTeamUI() : void
      {
         var _loc2_:BitmapData = null;
         var _loc1_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(!this.vsImg)
         {
            _loc2_ = new (this.loaderInfo.applicationDomain.getDefinition("battle_vs") as Class)();
            this.vsImg = new Bitmap(_loc2_);
            this.vsImg.x = 370;
         }
         if(!this.vsImg.parent)
         {
            this.addChild(this.vsImg);
         }
         if(!this.playerTeamName)
         {
            this.playerTeamName = new Label("lv 80 xxx",new TextFormat("宋体",12,16772806,null,null,null,null,null,"center"),null,false);
            this.playerTeamName.width = 260;
            this.playerTeamName.x = 385;
            this.playerTeamName.y = 9;
         }
         if(!_loc1_.cardModule)
         {
            this.playerTeamName.text = "Lv." + _loc1_.playerTeamModel.leaderLevel + "  " + _loc1_.playerTeamModel.teamName;
         }
         else
         {
            this.playerTeamName.y = 9;
            if(!SourceManager.record)
            {
               this.playerTeamName.text = "  " + BattleConfiger.getInstance().battlePara.selfLeaderName;
            }
            else
            {
               this.playerTeamName.text = "  " + _loc1_.playerTeamModel.teamName;
            }
         }
         if(!this.playerTeamName.parent)
         {
            this.addChild(this.playerTeamName);
         }
         if(!this.armyTeamName)
         {
            this.armyTeamName = new Label("lv 90 xxx",new TextFormat("宋体",12,16772806,null,null,null,null,null,"center"),null);
            this.armyTeamName.x = 696;
            this.armyTeamName.y = 9;
            this.addChild(this.armyTeamName);
         }
         if(!_loc1_.cardModule)
         {
            this.armyTeamName.text = "Lv." + _loc1_.armyTeamModel.leaderLevel + "  " + _loc1_.armyTeamModel.teamName;
         }
         else
         {
            this.armyTeamName.y = 9;
            if(!SourceManager.record)
            {
               this.armyTeamName.text = "  " + BattleConfiger.getInstance().battlePara.armyLeaderName;
            }
            else
            {
               this.armyTeamName.text = "  " + _loc1_.armyTeamModel.teamName;
            }
         }
         if(!this.roundLabel)
         {
            this.roundLabel = new Label("00",new TextFormat("宋体",20,16772806),[new GlowFilter(2565927,1,4,4,1000)]);
            this.roundLabel.x = 595;
            this.roundLabel.y = 18;
         }
         if(!this.roundLabel.parent)
         {
            this.addChild(this.roundLabel);
         }
         if(!this.seePlayerDetailInfo)
         {
            this.seePlayerDetailInfo = new BattleButton(Globalization.getString("Globalization.202"),68);
            this.seePlayerDetailInfo.x = 514;
            this.seePlayerDetailInfo.y = 46;
            this.seePlayerDetailInfo.addEventListener(MouseEvent.CLICK,this.handleSeePlayerTeamData);
         }
         if(!this.seePlayerDetailInfo.parent)
         {
            this.addChild(this.seePlayerDetailInfo);
         }
         if(!this.seeArmyDetailInfo)
         {
            this.seeArmyDetailInfo = new BattleButton(Globalization.getString("Globalization.202"),68);
            this.seeArmyDetailInfo.addEventListener(MouseEvent.CLICK,this.handleSeeArmyTeamData);
         }
         if(!this.seeArmyDetailInfo.parent)
         {
            this.addChild(this.seeArmyDetailInfo);
            this.seeArmyDetailInfo.x = 664;
            this.seeArmyDetailInfo.y = 46;
         }
         this.refresh();
      }
      
      private function removeTeamUI() : void
      {
      }
      
      private function showHeroInfoWindow(param1:uint = 1) : void
      {
         this.removeHeroInfoWindow();
         if(param1 == 1)
         {
            if(PlayerListModel.instance.teamAIsHero)
            {
               this.info = new HeroInfoWindow(param1);
               this.windowName = HeroInfoWindow.NAME;
            }
            else
            {
               this.info = new ArmyInfoWindow(param1);
               this.windowName = ArmyInfoWindow.NAME;
            }
         }
         else if(PlayerListModel.instance.teamBIsHero)
         {
            this.info = new HeroInfoWindow(param1);
            this.windowName = HeroInfoWindow.NAME;
         }
         else
         {
            this.info = new ArmyInfoWindow(param1);
            this.windowName = ArmyInfoWindow.NAME;
         }
         PopUpCenter.addPopUp(this.windowName,this.info,true,true);
      }
      
      public function removeHeroInfoWindow() : void
      {
         if(Boolean(this.info) && Boolean(this.info.parent))
         {
            PopUpCenter.removePopUp(this.windowName);
         }
         this.info = null;
      }
      
      protected function handleSeeArmyTeamData(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(_loc2_.gameResult.type == GameResultModel.TYPE_KA_PAI)
         {
            this.info = new KaPaiInfoWindow();
            this.windowName = KaPaiInfoWindow.NAME;
            PopUpCenter.addPopUp(this.windowName,this.info,true,true,PlayerListModel.instance.teamBData);
            return;
         }
         this.showHeroInfoWindow(2);
      }
      
      protected function handleSeePlayerTeamData(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(_loc2_.gameResult.type == GameResultModel.TYPE_KA_PAI)
         {
            this.info = new KaPaiInfoWindow();
            this.windowName = KaPaiInfoWindow.NAME;
            PopUpCenter.addPopUp(this.windowName,this.info,true,true,PlayerListModel.instance.teamAData);
         }
         else
         {
            this.showHeroInfoWindow(1);
         }
      }
      
      public function resetFormation() : void
      {
         if(this._formationOfGamePlayer)
         {
            this._formationOfGamePlayer.reset();
         }
         if(this._formationOfArmy)
         {
            this._formationOfArmy.reset();
         }
      }
      
      public function get formationOfGamePlayer() : BattleFormation
      {
         return this._formationOfGamePlayer;
      }
      
      public function get formationOfArmy() : BattleFormation
      {
         return this._formationOfArmy;
      }
   }
}

