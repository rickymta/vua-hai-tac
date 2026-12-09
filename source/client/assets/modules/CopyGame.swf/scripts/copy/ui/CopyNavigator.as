package copy.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   
   public class CopyNavigator extends Sprite
   {
      
      private var uiManager:UIManager;
      
      public var copyNameBTN:Button;
      
      public var btn_prev:Button;
      
      public var btn_next:Button;
      
      public var backTown_btn:Button;
      
      public var copyPrize_btn:Button;
      
      public var mail_btn:Button;
      
      public var uibg:UISkin;
      
      public function CopyNavigator()
      {
         super();
         this.copyNameBTN = new Button("",TextFormatLib.format_0xFFB932_12px,117,UIManager.getMultiUISkin("button_big"));
         this.copyNameBTN.textLabel.filters = [FilterLib.glow_0x272727];
         this.copyNameBTN.x = 417;
         this.copyNameBTN.y = 578;
         this.copyNameBTN.width = 117;
         this.copyNameBTN.height = 25;
         this.addChild(this.copyNameBTN);
         this.btn_prev = new Button("",null,23,UIManager.getMultiUISkin("button_left"));
         this.btn_prev.x = 384;
         this.btn_prev.y = 581;
         this.btn_prev.width = 23;
         this.btn_prev.height = 23;
         this.addChild(this.btn_prev);
         this.btn_next = new Button("",null,23,UIManager.getMultiUISkin("button_right"));
         this.btn_next.x = 544;
         this.btn_next.y = 581;
         this.btn_next.width = 23;
         this.btn_next.height = 23;
         this.addChild(this.btn_next);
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
         this.copyPrize_btn = new Button("",null,66,UIManager.getMultiUISkin("copyPrize"));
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

