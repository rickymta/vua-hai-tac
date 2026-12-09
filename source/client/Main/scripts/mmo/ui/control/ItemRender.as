package mmo.ui.control
{
   public class ItemRender extends UISprite
   {
      
      protected var data:Object;
      
      protected var itemsArr:Array;
      
      protected var _moreData:Object;
      
      protected var focusPane:UISprite;
      
      protected var selectPane:UISprite;
      
      public function ItemRender()
      {
         super();
         this.selectPane = new UISprite();
         this.selectPane.mouseEnabled = false;
         addChild(this.selectPane);
         this.focusPane = new UISprite();
         this.focusPane.mouseEnabled = false;
         addChild(this.focusPane);
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
      }
      
      public function setData(param1:Object, param2:Array = null) : void
      {
         this.data = param1;
      }
      
      public function handler_focusIn(param1:UISkin) : void
      {
         this.focusPane.addChild(param1);
      }
      
      public function handler_focusOut() : void
      {
         while(this.focusPane.numChildren)
         {
            this.focusPane.removeChildAt(0);
         }
      }
      
      public function handler_selected(param1:UISkin) : void
      {
         this.selectPane.addChild(param1);
      }
      
      override public function dispose() : void
      {
         while(this.focusPane.numChildren)
         {
            this.focusPane.removeChildAt(0);
         }
         while(this.selectPane.numChildren)
         {
            this.selectPane.removeChildAt(0);
         }
         super.dispose();
      }
      
      public function getData() : Object
      {
         return this.data;
      }
   }
}

