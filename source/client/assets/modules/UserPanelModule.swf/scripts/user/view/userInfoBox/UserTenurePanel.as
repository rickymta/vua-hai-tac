package user.view.userInfoBox
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import user.mediator.UserTenureMediator;
   
   public class UserTenurePanel extends UISprite implements IModulePart
   {
      
      public var txt_belly:Label;
      
      public var txt_gold:Label;
      
      public var txt_prestige:Label;
      
      public var txt_experence:Label;
      
      public var belly:UISprite;
      
      public var gold:UISprite;
      
      public var prestige:UISprite;
      
      public var experence:UISprite;
      
      public var btn_reCharge:Button;
      
      public var btn_gift:Button;
      
      public function UserTenurePanel()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("money_bg");
         addChild(_loc1_);
         this.belly = new UISprite();
         this.belly.x = 16;
         this.belly.y = 5;
         addChild(this.belly);
         var _loc2_:UISkin = UIManager.getUISkin("belly");
         _loc2_.y = 2;
         this.belly.addChild(_loc2_);
         this.txt_belly = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         this.txt_belly.x = 15;
         this.belly.addChild(this.txt_belly);
         this.experence = new UISprite();
         this.experence.x = 77;
         this.experence.y = 5;
         addChild(this.experence);
         var _loc3_:UISkin = UIManager.getUISkin("experence");
         _loc3_.y = 1;
         this.experence.addChild(_loc3_);
         this.txt_experence = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         this.txt_experence.x = 15;
         this.experence.addChild(this.txt_experence);
         this.prestige = new UISprite();
         this.prestige.x = 135;
         this.prestige.y = 5;
         addChild(this.prestige);
         var _loc4_:UISkin = UIManager.getUISkin("prestige");
         _loc4_.y = 2;
         this.prestige.addChild(_loc4_);
         this.txt_prestige = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         this.txt_prestige.x = 15;
         this.prestige.addChild(this.txt_prestige);
         this.btn_reCharge = new Button("",null,33,UIManager.getMultiUISkin("btn_chong2"));
         this.btn_reCharge.x = 267;
         this.btn_reCharge.y = 6;
         addChild(this.btn_reCharge);
         this.gold = new UISprite();
         this.gold.x = 197;
         this.gold.y = 5;
         addChild(this.gold);
         var _loc5_:UISkin = UIManager.getUISkin("gold");
         _loc5_.y = 2;
         this.gold.addChild(_loc5_);
         this.txt_gold = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         this.txt_gold.x = 15;
         this.gold.addChild(this.txt_gold);
         this.btn_gift = new Button("",null,21,UIManager.getMultiUISkin("btn_li2"));
         this.btn_gift.x = 305;
         this.btn_gift.y = 6;
         addChild(this.btn_gift);
         this.x = (Core.stgW - this.width) / 2;
         this.y = 1;
         AppFacade.instance.registerMediator(new UserTenureMediator(this));
      }
      
      public function show(param1:Object) : void
      {
      }
      
      public function close() : void
      {
      }
   }
}

