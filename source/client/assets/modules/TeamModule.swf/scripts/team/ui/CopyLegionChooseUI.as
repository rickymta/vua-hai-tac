package team.ui
{
   import flash.display.Sprite;
   import mmo.ui.control.page.PageNavigator;
   
   public class CopyLegionChooseUI extends Sprite
   {
      
      public var pageNav:PageNavigator;
      
      public var ctrlCopies:Vector.<CtrlCopy>;
      
      public function CopyLegionChooseUI()
      {
         var _loc1_:CtrlCopy = null;
         super();
         this.ctrlCopies = new Vector.<CtrlCopy>();
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new CtrlCopy();
            _loc1_.x = 10 + (_loc1_.width + 5) * _loc2_;
            _loc1_.y = 40;
            addChild(_loc1_);
            this.ctrlCopies.push(_loc1_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new CtrlCopy();
            _loc1_.x = 10 + (_loc1_.width + 5) * _loc2_;
            _loc1_.y = 40 + _loc1_.height + 5;
            addChild(_loc1_);
            this.ctrlCopies.push(_loc1_);
            _loc2_++;
         }
         this.pageNav = new PageNavigator();
         this.pageNav.x = 295;
         this.pageNav.y = 438;
         addChild(this.pageNav);
      }
   }
}

