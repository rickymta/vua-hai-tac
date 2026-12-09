package mmo.ui.control.tree
{
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class TreeNodeModel extends UISprite
   {
      
      public var nodeId:String;
      
      public var isGet:Boolean;
      
      public var parentId:String;
      
      protected var _data:Object;
      
      protected var focusPane:UISprite;
      
      protected var selectPane:UISprite;
      
      public function TreeNodeModel()
      {
         super();
         this.selectPane = new UISprite();
         this.selectPane.mouseEnabled = false;
         addChild(this.selectPane);
         this.focusPane = new UISprite();
         this.focusPane.mouseEnabled = false;
         addChild(this.focusPane);
         this.selectPane.x = -20;
         this.focusPane.x = -20;
      }
      
      public function set data(param1:Object) : void
      {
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
      
      public function resetSelected() : void
      {
         while(this.selectPane.numChildren)
         {
            this.selectPane.removeChildAt(0);
         }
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
      
      public function get isParentNode() : Boolean
      {
         return false;
      }
      
      public function get data() : Object
      {
         return null;
      }
   }
}

