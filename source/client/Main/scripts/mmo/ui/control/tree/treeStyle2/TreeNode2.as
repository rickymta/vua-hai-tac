package mmo.ui.control.tree.treeStyle2
{
   import flash.display.Sprite;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tree.TreeNodeModel;
   
   public class TreeNode2 extends TreeNodeModel
   {
      
      private var label:Label;
      
      public function TreeNode2()
      {
         super();
         this.label = new Label("",TextFormatLib.format_0xFFED89_12px);
         var _loc1_:Sprite = new Sprite();
         _loc1_.graphics.beginFill(16711680,0);
         _loc1_.graphics.drawRect(-20,0,100,18);
         _loc1_.graphics.endFill();
         addChild(_loc1_);
         addChild(this.label);
      }
      
      override public function set data(param1:Object) : void
      {
         this._data = param1;
         this.label.text = param1.toString();
      }
      
      override public function get data() : Object
      {
         return this._data;
      }
   }
}

