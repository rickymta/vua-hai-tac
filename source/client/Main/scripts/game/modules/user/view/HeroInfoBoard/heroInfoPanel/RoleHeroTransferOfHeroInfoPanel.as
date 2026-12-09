package game.modules.user.view.HeroInfoBoard.heroInfoPanel
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill.RoleHeroLearnSkillWindow;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.RoleHeroTransforWindow;
   import game.modules.user.view.ToolTipArea;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.SingleTextToolTipContent;
   import mmo.ui.control.label.Label;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class RoleHeroTransferOfHeroInfoPanel extends UISprite
   {
      
      private var tipLabel:Label;
      
      public var transferBtn:Button;
      
      public var tansferBtnTipArea:ToolTipArea;
      
      public var learnSkillBtn:Button;
      
      public function RoleHeroTransferOfHeroInfoPanel()
      {
         super();
         this.tipLabel = new Label(Globalization.getString("hero.71"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.tipLabel.htmlText = Globalization.getString("hero.71");
         this.tipLabel.x = 14;
         this.tipLabel.y = 32;
         this.addChild(this.tipLabel);
         this.transferBtn = new Button("",TextFormatLib.format_0xFFB932_12px,58,UIManager.getMultiUISkin("hero_transfer"));
         this.transferBtn.textLabel.filters = [FilterLib.glow_0x272727];
         this.transferBtn.x = 202;
         this.transferBtn.y = 18;
         this.transferBtn.setTextOffset(0,-2);
         this.transferBtn.addEventListener(MouseEvent.CLICK,this.onTransferClick);
         this.addChild(this.transferBtn);
         this.learnSkillBtn = new Button("",TextFormatLib.format_0xFFB932_12px,58,UIManager.getMultiUISkin("herp_equip_skill"));
         this.learnSkillBtn.textLabel.filters = [FilterLib.glow_0x272727];
         this.learnSkillBtn.x = 276;
         this.learnSkillBtn.y = 16;
         this.learnSkillBtn.setTextOffset(0,-2);
         this.learnSkillBtn.addEventListener(MouseEvent.CLICK,this.onLearnSkillClick);
         this.addChild(this.learnSkillBtn);
      }
      
      public function showDisableTip() : void
      {
         if(this.tansferBtnTipArea == null)
         {
            this.tansferBtnTipArea = new ToolTipArea(this.transferBtn.width + 5,this.transferBtn.height + 5,SingleTextToolTipContent);
            this.addChild(this.tansferBtnTipArea);
            this.tansferBtnTipArea.x = this.transferBtn.x;
            this.tansferBtnTipArea.y = this.transferBtn.y;
         }
         this.tansferBtnTipArea.showString = Globalization.getString("hero.132");
      }
      
      public function disposeDisableTip() : void
      {
         if(this.tansferBtnTipArea != null)
         {
            DisplayHelper.removeFromStage(this.tansferBtnTipArea);
            this.tansferBtnTipArea.dispose();
            CustomToolTipManager.instance.remove(this.tansferBtnTipArea);
            this.tansferBtnTipArea = null;
         }
      }
      
      protected function onLearnSkillClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         GuideManager.getInstance().nextStep(Step.FRIEND,3);
         PopUpCenter.addPopUp(RoleHeroLearnSkillWindow.NAME,new RoleHeroLearnSkillWindow(),true,true);
      }
      
      protected function onTransferClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         GuideManager.getInstance().nextStep(Step.FRIEND,2);
         PopUpCenter.addPopUp(RoleHeroTransforWindow.NAME,new RoleHeroTransforWindow(),true,true);
      }
   }
}

