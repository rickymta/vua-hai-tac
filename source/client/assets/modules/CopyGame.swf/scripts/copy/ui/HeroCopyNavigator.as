package copy.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   
   public class HeroCopyNavigator extends Sprite
   {
      
      private var uiManager:UIManager;
      
      public var copyNameBTN:Button;
      
      public var btn_prev:Button;
      
      public var btn_next:Button;
      
      public var backTown_btn:Button;
      
      public var copyPrize_btn:Button;
      
      public var mail_btn:Button;
      
      public var uibg:UISkin;
      
      public function HeroCopyNavigator()
      {
         super();
         this.uibg = UIManager.getUISkin("green_bottombg");
         this.uibg.x = 145;
         this.uibg.y = 48;
         this.uibg.width = 1032;
         this.uibg.height = 34;
         addChild(this.uibg);
         this.backTown_btn = new Button("",null,55,UIManager.getMultiUISkin("btn_return"));
         this.backTown_btn.x = 1222;
         this.backTown_btn.y = 20;
         addChild(this.backTown_btn);
         this.mail_btn = new Button("",null,61,UIManager.getMultiUISkin("btn_mail"));
         this.mail_btn.x = 1131;
         this.mail_btn.y = 20;
         addChild(this.mail_btn);
         this.copyPrize_btn = new Button();
      }
   }
}

