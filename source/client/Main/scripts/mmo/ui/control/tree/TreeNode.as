package mmo.ui.control.tree
{
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   
   public class TreeNode extends TreeNodeModel
   {
      
      private var label:Label;
      
      public function TreeNode()
      {
         super();
         this.label = new Label("",TextFormatLib.white_12px);
         this.label.textColor = 12562048;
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

