package copy.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   
   public class EliteCopyNavigator extends Sprite
   {
      
      private var uiManager:UIManager;
      
      public var copyNameBTN:Button;
      
      public var btn_prev:Button;
      
      public var btn_next:Button;
      
      public var backTown_btn:Button;
      
      public var copyPrize_btn:Button;
      
      public var mail_btn:Button;
      
      public var uibg:UISkin;
      
      public function EliteCopyNavigator()
      {
         super();
         this.uibg = UIManager.getUISkin("green_bottombg");
         this.uibg.x = 1045;
         this.uibg.y = 48;
         this.uibg.width = 212;
         this.uibg.height = 34;
         addChild(this.uibg);
         this.backTown_btn = new Button("",null,55,UIManager.getMultiUISkin("btn_return"));
         this.backTown_btn.x = 1202;
         this.backTown_btn.y = 20;
         this.addChild(this.backTown_btn);
         this.copyPrize_btn = new Button("",null,66,UIManager.getMultiUISkin("elite_prize_btn"));
         this.copyPrize_btn.x = 1058;
         this.copyPrize_btn.y = 20;
         this.addChild(this.copyPrize_btn);
         this.mail_btn = new Button("",null,61,UIManager.getMultiUISkin("btn_mail"));
         this.mail_btn.x = 1131;
         this.mail_btn.y = 20;
         this.addChild(this.mail_btn);
      }
   }
}

