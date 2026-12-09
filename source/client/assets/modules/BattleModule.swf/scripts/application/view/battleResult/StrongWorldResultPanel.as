package application.view.battleResult
{
   import application.model.BattleDataProxy;
   import application.view.components.TxtStarNumComp;
   import flashx.textLayout.formats.TextAlign;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import org.puremvc.as3.patterns.facade.Facade;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class StrongWorldResultPanel extends BattleResultPanel
   {
      
      private var starsInfo:Label;
      
      private var nextInfo:Label;
      
      private var overViewInfo:Label;
      
      private var bg1:UISkin;
      
      private var battleHeroImg:BattleResultHeroImgList;
      
      public var getRewardBtn:Button;
      
      public var againFightBtn:Button;
      
      private var starCom:TxtStarNumComp;
      
      private var scoreCom:TxtStarNumComp;
      
      public var leftFightNumLb:Label;
      
      public function StrongWorldResultPanel()
      {
         super();
         _labelOfItem.text = Globalization.getString("battle.bloodwar.4");
         labelOfExp.text = Globalization.getString("StrongWorldFight.1");
         _labelOfItem.y -= 20;
         _labelItemSkin.y -= 20;
         addChild(this.overViewInfo = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.overViewInfo.x = 270;
         this.overViewInfo.y = 80;
         this.overViewInfo.autoSize = TextAlign.CENTER;
         addChild(this.starsInfo = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.starsInfo.x = 210;
         this.starsInfo.y = 110;
         addChild(this.nextInfo = new Label("",TextFormatLib.format_0xFF0000_12px_s));
         this.nextInfo.x = 160;
         this.nextInfo.y = 150;
         this.battleHeroImg = new BattleResultHeroImgList();
         this.battleHeroImg.x = 20;
         this.battleHeroImg.y = 75;
         addChild(this.battleHeroImg);
         this.getRewardBtn = new Button(Globalization.getString("Gl.77"),null,73,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.getRewardBtn.y = 365;
         addChild(this.getRewardBtn);
         this.againFightBtn = new Button(Globalization.getString("copy.54"),null,73);
         this.againFightBtn.y = 365;
         addChild(this.againFightBtn);
         this.leftFightNumLb = new Label("",TextFormatLib.format_0xffed89_14px);
         this.leftFightNumLb.x = 365;
         this.leftFightNumLb.y = 220;
         addChild(this.leftFightNumLb);
         this.starCom = new TxtStarNumComp();
         this.starCom.x = 37;
         this.starCom.y = 300 - 10;
         addChild(this.starCom);
         this.scoreCom = new TxtStarNumComp();
         this.scoreCom.x = 37;
         this.scoreCom.y = this.starCom.y + 40;
         addChild(this.scoreCom);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         super.battleHero.visible = false;
         super._itemBackSkin.height = 80;
         super._itemBackSkin.y = 285;
         super.teamBPrestigeInfo.visible = false;
         super._secondLineSkin.visible = false;
         super.teamPrestigeValue.visible = false;
         this.updateResultWinInfo();
      }
      
      public function updateResultWinInfo() : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:Array = null;
         var _loc10_:Number = NaN;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:String = null;
         var _loc15_:Array = null;
         var _loc16_:Array = null;
         var _loc1_:BattleDataProxy = Facade.getInstance().retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(_loc1_) && Boolean(_loc1_.gameResult))
         {
            this.battleHeroImg.refresh(_loc1_.gameResult.heroList,false,true);
            if(_loc1_.gameResult.isWin)
            {
               _loc2_ = int(_loc1_.gameResult.data.reward.hard);
               _loc3_ = _loc1_.gameResult.data.appraisal;
               _loc4_ = _loc2_ % 3;
               _loc5_ = [];
               _loc7_ = Math.floor(_loc2_ / 3);
               _loc9_ = [];
               if(_loc4_ == 0)
               {
                  _loc6_ = XmlManager.strongWorldXml.children().attribute("easyRewardBase");
               }
               else if(_loc4_ == 1)
               {
                  _loc6_ = XmlManager.strongWorldXml.children().attribute("normalRewardBase");
               }
               else if(_loc4_ == 2)
               {
                  _loc6_ = XmlManager.strongWorldXml.children().attribute("hardRewardBase");
               }
               _loc8_ = XmlManager.strongWorldXml.children().attribute("appraiseRate");
               _loc9_ = _loc8_.split(",");
               _loc13_ = 0;
               while(_loc13_ < _loc9_.length)
               {
                  _loc16_ = String(_loc9_[_loc13_]).split("|");
                  if(_loc16_[0] == _loc3_)
                  {
                     _loc10_ = Number(_loc16_[1]);
                  }
                  _loc13_++;
               }
               _loc5_ = _loc6_.split(",");
               _loc14_ = _loc5_[_loc7_];
               _loc15_ = [];
               if(_loc14_ != "")
               {
                  _loc15_ = _loc14_.split("|");
                  _loc11_ = int(_loc15_[0]);
                  _loc12_ = int(_loc15_[1]);
               }
               this.starCom.setTxtLbValue(Globalization.getString("StrongWorldFight.4"),_loc11_,Globalization.getString("StrongWorldFight.6"),_loc10_,Globalization.getString("StrongWorldFight.9"),Math.floor(_loc10_ * _loc11_));
               this.scoreCom.setTxtLbValue(Globalization.getString("StrongWorldFight.5"),_loc12_,Globalization.getString("StrongWorldFight.7"),_loc10_,Globalization.getString("StrongWorldFight.8"),Math.floor(_loc10_ * _loc12_));
               this.starCom.visible = true;
               this.scoreCom.visible = true;
            }
            else
            {
               this.starCom.visible = false;
               this.scoreCom.visible = false;
            }
         }
         if(SourceManager.record)
         {
            this.getRewardBtn.enabled = false;
            this.againFightBtn.enabled = false;
         }
      }
   }
}

