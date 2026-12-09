package attackongeneralsfightmodule.mvc.view.components
{
   import attackongeneralsfightmodule.mvc.model.vo.ReportVO;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   
   public class WarReplayWin extends UISprite
   {
      
      public var scro:ScrollPane;
      
      public var sp:UISprite;
      
      public function WarReplayWin()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("bg_v5");
         _loc1_.setSize(267,143);
         this.addChild(_loc1_);
         this.scro = new ScrollPane(265,120);
         this.scro.y = 10;
         this.addChild(this.scro);
         this.sp = new UISprite();
         this.scro.addToPane(this.sp);
      }
      
      public function setRepaly(param1:Vector.<ReportVO>) : void
      {
         var _loc3_:WarRepalyItem = null;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            if(param1[_loc2_])
            {
               _loc3_ = new WarRepalyItem();
               _loc3_.y = 24 * _loc2_ + 10;
               _loc3_.setItemData(param1[_loc2_]);
               this.sp.addChild(_loc3_);
            }
            _loc2_++;
         }
         this.scro.nowUpdateUI();
         this.scro.scrollTo(1);
      }
      
      override public function get width() : Number
      {
         return 267;
      }
   }
}

