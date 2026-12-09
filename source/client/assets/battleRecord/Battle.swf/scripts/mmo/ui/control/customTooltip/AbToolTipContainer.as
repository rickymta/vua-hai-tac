package mmo.ui.control.customTooltip
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.DisplayHelper;
   
   public class AbToolTipContainer extends UISprite implements IToolTipContainer
   {
      
      protected var bgSkin:UISkin;
      
      protected var _count:int;
      
      private var postionType:String = "rightTop";
      
      public var disposed:Boolean;
      
      public function AbToolTipContainer(param1:UISkin = null)
      {
         super();
         if(!param1)
         {
            this.bgSkin = UIManager.getUISkin("info_bg");
         }
         else
         {
            this.bgSkin = param1;
         }
         addChild(this.bgSkin);
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.tabEnabled = false;
         this.tabChildren = false;
      }
      
      public function get count() : int
      {
         return this._count;
      }
      
      public function upCountNumber() : void
      {
         ++this._count;
      }
      
      public function downCountNumber() : void
      {
         --this._count;
      }
      
      public function resetCountNumber() : void
      {
         this._count = 0;
      }
      
      public function show(param1:Object = null) : void
      {
      }
      
      protected function resizeBackGroundSize(param1:uint, param2:uint) : void
      {
         this.bgSkin && this.bgSkin.setSize(param1,param2);
      }
      
      override public function dispose() : void
      {
         if(!this.disposed)
         {
            super.dispose();
            DisplayHelper.removeFromStage(this.bgSkin);
            this.bgSkin = null;
            this.disposed = true;
         }
      }
   }
}

