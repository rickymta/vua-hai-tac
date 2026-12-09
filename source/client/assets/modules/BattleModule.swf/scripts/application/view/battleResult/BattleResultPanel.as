package application.view.battleResult
{
   import application.model.BattleDataProxy;
   import flash.display.Bitmap;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ScaleWindow;
   import model.GameResultModel;
   import model.PlayerListModel;
   import org.puremvc.as3.patterns.facade.Facade;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class BattleResultPanel extends ScaleWindow
   {
      
      public static const NAME:String = "BattleResultPanel123";
      
      public var battleHero:BattleResultHeroImgList;
      
      private var watchHero:BattleResultHeroImgList;
      
      private var scoreLevel:BattleResultScoreAnimation;
      
      private var teamAHpInfo:Label;
      
      private var teamAHpVlaue:Label;
      
      private var teamBHpInfo:Label;
      
      private var teamBHpValue:Label;
      
      private var teamAPrestigeInfo:Label;
      
      public var teamBPrestigeInfo:Label;
      
      public var teamPrestigeValue:Label;
      
      public var gainEquip:BattleResultGainEquipList;
      
      public var replay:Button;
      
      public var exit:Button;
      
      public var helpButton:Button;
      
      private var _bgSkin:UISkin;
      
      private var _firstLineSkin:UISkin;
      
      public var _secondLineSkin:UISkin;
      
      public var _itemBackSkin:UISkin;
      
      private var _resultImg:Bitmap;
      
      private var _round:Label;
      
      protected var _labelOfItem:Label;
      
      protected var _labelItemSkin:UISkin;
      
      protected var labelOfExp:Label;
      
      private const WIDTH:uint = 545;
      
      private var labelSkin:UISkin;
      
      public function BattleResultPanel()
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         super(_loc1_);
         this.setSize(this.WIDTH,405);
         this.allowDrag = false;
         this.addUI();
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.updateTeamUI();
      }
      
      private function updateTeamUI() : void
      {
         var _loc2_:GameResultModel = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:BattleDataProxy = Facade.getInstance().retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(_loc1_) && Boolean(_loc1_.gameResult))
         {
            if(this.scoreLevel)
            {
               this.scoreLevel.show(_loc1_.gameResult.appraisal);
            }
            _loc2_ = _loc1_.gameResult;
            this.teamPrestigeValue.text = "" + _loc2_.teamExp;
            this.teamAHpVlaue.text = "" + _loc2_.teamAHpCost;
            this.teamBHpValue.text = "" + _loc2_.teamBHpCost;
            this._round.text = Globalization.getString("battle.8") + ":" + _loc2_.round;
            this.battleHero.refresh(_loc1_.gameResult.heroList,_loc2_.teamExp > 0);
            this._resultImg.bitmapData = SourceManager.instance.getGameResultBitmap(_loc2_.appraisal.toLowerCase());
            this._resultImg.x = (this.WIDTH - this._resultImg.width) / 2;
            this._resultImg.y = -this._resultImg.height / 2 + 5;
            if(this.gainEquip != null)
            {
               if(Boolean(_loc2_.equip) && _loc2_.equip.length > 0)
               {
                  _loc3_ = int(_loc2_.equip.length);
                  _loc4_ = 0;
                  while(_loc4_ < _loc3_)
                  {
                     this.gainEquip.addItem(_loc2_.equip[_loc4_]);
                     _loc4_++;
                  }
               }
            }
         }
      }
      
      private function addUI() : void
      {
         if(this._bgSkin == null)
         {
            this._bgSkin = SourceManager.instance.getSkinByName("battle_result_bg");
            this._bgSkin.x = 6;
            this._bgSkin.y = 50;
            this._bgSkin.width = 532;
            this._bgSkin.height = 160;
         }
         if(!this._bgSkin.parent)
         {
            this.pane.addChild(this._bgSkin);
         }
         if(!this._firstLineSkin)
         {
            this._firstLineSkin = SourceManager.instance.getSkinByName("battle_text_BG");
            this._firstLineSkin.width = 320;
            this._firstLineSkin.height = 22;
            this._firstLineSkin.x = 20;
            this._firstLineSkin.y = 222;
         }
         if(!this._firstLineSkin.parent)
         {
            this.pane.addChild(this._firstLineSkin);
         }
         if(!this._secondLineSkin)
         {
            this._secondLineSkin = SourceManager.instance.getSkinByName("battle_text_BG");
            this._secondLineSkin.width = 320;
            this._secondLineSkin.height = 22;
            this._secondLineSkin.x = 20;
            this._secondLineSkin.y = 246;
         }
         if(!this._secondLineSkin.parent)
         {
            this.pane.addChild(this._secondLineSkin);
         }
         if(!this.scoreLevel)
         {
            this.scoreLevel = new BattleResultScoreAnimation();
            this.scoreLevel.x = 404;
            this.scoreLevel.y = 264;
         }
         if(!this.scoreLevel.parent)
         {
            this.addChild(this.scoreLevel);
         }
         if(!this.teamAHpInfo)
         {
            this.teamAHpInfo = new Label(Globalization.getString("battle.36"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
            this.teamAHpInfo.x = 35;
            this.teamAHpInfo.y = 224;
         }
         if(!this.teamAHpInfo.parent)
         {
            this.addChild(this.teamAHpInfo);
         }
         if(!this.teamAHpVlaue)
         {
            this.teamAHpVlaue = new Label("" + PlayerListModel.instance.teamAHpChange,TextFormatLib.format_0xFFFFFF_11px,[FilterLib.glow_0x272727]);
            this.teamAHpVlaue.x = this.teamAHpInfo.x + this.teamAHpInfo.width + 8;
            this.teamAHpVlaue.y = 225;
         }
         if(!this.teamAHpVlaue.parent)
         {
            this.addChild(this.teamAHpVlaue);
         }
         if(!this.teamBHpInfo)
         {
            this.teamBHpInfo = new Label(Globalization.getString("battle.37"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
            this.teamBHpInfo.x = 190;
            this.teamBHpInfo.y = 224;
         }
         if(!this.teamBHpInfo.parent)
         {
            this.addChild(this.teamBHpInfo);
         }
         if(!this.teamBHpValue)
         {
            this.teamBHpValue = new Label("",TextFormatLib.format_0xFFFFFF_11px,[FilterLib.glow_0x272727]);
            this.teamBHpValue.x = this.teamBHpInfo.x + this.teamBHpInfo.width + 8;
            this.teamBHpValue.y = 225;
         }
         if(!this.teamBHpValue.parent)
         {
            this.addChild(this.teamBHpValue);
         }
         if(!this._round)
         {
            this._round = new Label(Globalization.getString("battle.8"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
            this._round.x = 462;
            this._round.y = 26;
         }
         if(!this._round.parent)
         {
            this.addChild(this._round);
         }
         if(!this.teamBPrestigeInfo)
         {
            this.teamBPrestigeInfo = new Label(Globalization.getString("battle.38"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
            this.teamBPrestigeInfo.x = 35;
            this.teamBPrestigeInfo.y = 247;
         }
         if(!this.teamBPrestigeInfo.parent)
         {
            this.addChild(this.teamBPrestigeInfo);
         }
         if(!this.teamPrestigeValue)
         {
            this.teamPrestigeValue = new Label("",TextFormatLib.format_0xFFFFFF_11px,[FilterLib.glow_0x272727]);
            this.teamPrestigeValue.x = this.teamBPrestigeInfo.x + this.teamBPrestigeInfo.width + 8;
            this.teamPrestigeValue.y = 247;
         }
         if(!this.teamPrestigeValue.parent)
         {
            this.addChild(this.teamPrestigeValue);
         }
         if(!this._itemBackSkin)
         {
            this._itemBackSkin = SourceManager.instance.getSkinByName("battle_text_BG");
            this._itemBackSkin.width = 320;
            this._itemBackSkin.height = 56;
            this._itemBackSkin.x = 26;
            this._itemBackSkin.y = 300;
         }
         if(!this._itemBackSkin.parent)
         {
            this.pane.addChild(this._itemBackSkin);
         }
         if(!this.gainEquip)
         {
            this.gainEquip = new BattleResultGainEquipList();
            this.gainEquip.x = 19;
            this.gainEquip.y = 280;
         }
         if(!this.gainEquip.parent)
         {
            this.addChild(this.gainEquip);
         }
         if(!this.replay)
         {
            this.replay = new Button(Globalization.getString("battle.39"),null,73);
            this.replay.x = 150;
            this.replay.y = 365;
         }
         if(!this.replay.parent)
         {
            this.addChild(this.replay);
         }
         if(!this.exit)
         {
            this.exit = new Button(Globalization.getString("Globalization.37"),null,73);
            this.exit.x = 300;
            this.exit.y = 365;
         }
         if(!this.exit.parent)
         {
            this.addChild(this.exit);
         }
         if(this.helpButton == null)
         {
            this.helpButton = new Button(Globalization.getString("battle.40"),null,120,UIManager.getMultiUISkin("battleHelp_Btn_change"));
            this.helpButton.x = this.exit.x + this.exit.width + 13;
            this.helpButton.y = 365;
            this.helpButton.width = 120;
         }
         if(!this.helpButton.parent)
         {
            this.addChild(this.helpButton);
         }
         if(SourceManager.record)
         {
            this.exit.enabled = false;
         }
         this._resultImg = new Bitmap();
         this._resultImg.x = (this.WIDTH - this._resultImg.width) / 2;
         this._resultImg.y = 5;
         this.pane.addChild(this._resultImg);
         if(!this.labelSkin)
         {
            this.labelSkin = UIManager.getUISkin("title_bg_2");
         }
         if(!this.labelSkin.parent)
         {
            this.pane.addChild(this.labelSkin);
            this.labelSkin.width = 70;
            this.labelSkin.x = 5;
            this.labelSkin.y = 38;
         }
         this.labelOfExp = new Label(Globalization.getString("battle.41"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.pane.addChild(this.labelOfExp);
         this.labelOfExp.x = 5;
         this.labelOfExp.y = 41;
         if(!this._labelItemSkin)
         {
            this._labelItemSkin = UIManager.getUISkin("title_bg_2");
         }
         if(!this._labelItemSkin.parent)
         {
            this.pane.addChild(this._labelItemSkin);
            this._labelItemSkin.width = 70;
            this._labelItemSkin.y = 275;
            this._labelItemSkin.x = 4;
         }
         if(!this._labelOfItem)
         {
            this._labelOfItem = new Label(Globalization.getString("battle.42"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         }
         if(!this._labelOfItem.parent)
         {
            this._labelOfItem.y = 279;
            this._labelOfItem.x = 5;
            this.pane.addChild(this._labelOfItem);
         }
         if(!this.battleHero)
         {
            this.battleHero = new BattleResultHeroImgList();
            this.battleHero.x = 20;
            this.battleHero.y = 75;
         }
         if(!this.battleHero.parent)
         {
            this.pane.addChild(this.battleHero);
         }
      }
      
      private function removeUI() : void
      {
      }
   }
}

