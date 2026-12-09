package card.view
{
   import card.mc.FormationGroup;
   import card.mc.HeroPanel;
   import card.mediator.CardFormationMediator;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.createLabel;
   
   public class CardFormation extends PopUpWindow implements IModulePart
   {
      
      public var heroMc:HeroPanel;
      
      public var group:FormationGroup;
      
      public var btn_ready:Button;
      
      public var mc_cd:Label;
      
      private var readySkin:UISkin;
      
      public var txt_first:Label;
      
      public function CardFormation()
      {
         super(462,470,UIManager.getUISkin("win_guide"),false);
         isLive = false;
         canEscClose = false;
         setTitleImageData(AssetManager.getImgData("title_cardFormation"));
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc1_.setSize(444,30);
         pane.addChild(_loc1_);
         createLabel(Globalization.getString("cardFormation.4"),0,5,440,pane,"center",TextFormatLib.format_0xfff5ce_14px);
         this.heroMc = new HeroPanel();
         this.heroMc.y = 32;
         this.heroMc.x = 5;
         pane.addChild(this.heroMc);
         this.group = new FormationGroup();
         this.group.x = 153;
         this.group.y = 32;
         pane.addChild(this.group);
         this.txt_first = createLabel("",164,324,170,pane,"center",TextFormatLib.format_0xFF0000_14px,[FilterLib.glow_0x642400]);
         pane.addChild(this.txt_first);
         this.btn_ready = new Button("",TextFormatLib.format_0xFFB932_12px,100,UIManager.getMultiUISkin("btn_cardReady"));
         this.btn_ready.x = 204;
         this.btn_ready.y = 350;
         pane.addChild(this.btn_ready);
         _loc1_ = UIManager.getUISkin("cardF_dhs_bg");
         _loc1_.x = 340;
         _loc1_.y = 322;
         pane.addChild(_loc1_);
         this.mc_cd = createLabel("",340,328,56,pane,"center",TextFormatLib.format_0xE6E7E9_30px,[FilterLib.glow_0x642400]);
         this.mc_cd.mouseEnabled = false;
         this.readySkin = UIManager.getUISkin("cardF_daojishi");
         this.readySkin.x = 342;
         this.readySkin.y = 385;
         pane.addChild(this.readySkin);
         AppFacade.instance.registerMediator(new CardFormationMediator(this));
      }
      
      public function setReady() : void
      {
         this.readySkin && this.readySkin.parent && this.readySkin.parent.removeChild(this.readySkin);
         this.readySkin = UIManager.getUISkin("cardF_opponent_readying");
         this.readySkin.x = 330;
         this.readySkin.y = 385;
         pane.addChild(this.readySkin);
      }
      
      public function removeState() : void
      {
         this.readySkin && this.readySkin.parent && this.readySkin.parent.removeChild(this.readySkin);
         this.readySkin = null;
      }
      
      override public function show(param1:Object) : void
      {
         this.x = (Core.stgW - 462) / 2;
         this.y = (Core.stgH - 470) / 2;
         this.heroMc.addIconForFormationHero(param1.formationHeroes);
         super.show(param1);
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(CardFormationMediator.NAME);
         super.dispose();
      }
   }
}

