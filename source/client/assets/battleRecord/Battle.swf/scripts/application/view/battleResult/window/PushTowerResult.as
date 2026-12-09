package application.view.battleResult.window
{
   import application.view.battleResult.BattleResultProgressBar;
   import flash.filters.GlowFilter;
   import flash.system.ApplicationDomain;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class PushTowerResult extends ZiYuanZhan
   {
      
      public var levelIcon:UISkin;
      
      public var proBar:BattleResultProgressBar;
      
      public var level:Label;
      
      public var expUpinfo:Label;
      
      public var refreshCountLab:Label;
      
      public var refreshCount:Label;
      
      public var failCountLab:Label;
      
      public var failCount:Label;
      
      public function PushTowerResult()
      {
         var _loc4_:Class = null;
         super();
         try
         {
            _loc4_ = ApplicationDomain.currentDomain.getDefinition("tuituFightLevelIcon") as Class;
            addChild(this.levelIcon = UIManager.getUISkin("tuituFightLevelIcon"));
            this.levelIcon.x = 90;
            this.levelIcon.y = 35;
         }
         catch(e:Error)
         {
         }
         addChild(this.level = new Label("lv100",new TextFormat("Verdana",11,16759090),[new GlowFilter(2565927,1,2,2,10)]));
         this.level.x = 157;
         this.level.y = 54;
         addChild(this.expUpinfo = new Label("+9999999",new TextFormat("Verdana",11,2031448),[new GlowFilter(2565927,1,2,2,10)]));
         this.expUpinfo.x = this.level.x + 37;
         this.expUpinfo.y = this.level.y;
         var _loc1_:TextFormat = new TextFormat();
         _loc1_.size = 10;
         _loc1_.color = 16777215;
         var _loc2_:UISkin = SourceManager.instance.getSkinByName(BattleSkinNames.BATTLE_BLUE_PROGRESS_BAR_PROGRESSSKIN);
         var _loc3_:UISkin = SourceManager.instance.getSkinByName(BattleSkinNames.BATTLE_PROGRESS_BG_SKIN);
         addChild(this.proBar = new BattleResultProgressBar(10000,0,"",_loc2_,_loc3_,68,_loc1_));
         this.proBar.x = 157;
         this.proBar.y = 79;
         addChild(this.refreshCountLab = new Label(Globalization.getString("push.02"),TextFormatLib.format_0xFFB932_12px));
         this.refreshCountLab.x = 60;
         this.refreshCountLab.y = 305;
         addChild(this.refreshCount = new Label("+2",TextFormatLib.format_0x00FF00_12px));
         this.refreshCount.x = this.refreshCountLab.x + 60;
         this.refreshCount.y = this.refreshCountLab.y;
         addChild(this.failCountLab = new Label(Globalization.getString("push.03"),TextFormatLib.format_0xFFB932_12px));
         this.failCountLab.x = 190;
         this.failCountLab.y = 305;
         addChild(this.failCount = new Label("+2",TextFormatLib.format_0x00FF00_12px));
         this.failCount.x = this.failCountLab.x + 60;
         this.failCount.y = this.failCountLab.y;
         attackerNameValue.visible = false;
         attacktip.visible = false;
         underAttackerNameValue.visible = false;
         resultValue.visible = false;
         resultValue2.visible = false;
         underAttackerNameValue2.visible = false;
         endTip.visible = false;
      }
   }
}

