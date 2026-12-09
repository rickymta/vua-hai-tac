package mmo.ui.control.tree
{
   import mmo.ext.filter.FilterLib;
   
   public class TreeGpNodeModel extends TreeNodeModel
   {
      
      private var _isOpen:Boolean;
      
      public function TreeGpNodeModel()
      {
         super();
         selectPane.x = 0;
         focusPane.x = 0;
      }
      
      override public function get isParentNode() : Boolean
      {
         return true;
      }
      
      public function set isOpen(param1:Boolean) : void
      {
         this._isOpen = param1;
      }
      
      public function get isOpen() : Boolean
      {
         return this._isOpen;
      }
      
      public function setCanOpen(param1:Boolean) : void
      {
         if(param1)
         {
            this.filters = [];
         }
         else
         {
            this.filters = [FilterLib.enbaleFilter];
         }
      }
   }
}

