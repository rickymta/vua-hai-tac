package mmo.ui.control.tree.treeStyle2
{
   import game.manager.UIManager;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.tree.Tree;
   import mmo.ui.control.tree.TreeGpNodeModel;
   
   public class Tree3 extends Tree
   {
      
      public function Tree3(param1:ClassFactory = null, param2:ClassFactory = null, param3:int = 20, param4:int = 100)
      {
         super(param1,param2,param3,param4);
         this.setSelectedSkin(UIManager.getUISkin("select_mask"));
         this.setFocusSkin(UIManager.getUISkin("text_bg_4_select"));
         this.hGap = 10;
      }
      
      override public function addGp(param1:String, param2:Object) : TreeGpNodeModel
      {
         var _loc3_:TreeGpNode2 = super.addGp(param1,param2) as TreeGpNode2;
         if(param1 == "all")
         {
            _loc3_.setCanOpen(true);
            _loc3_.closeBtn.visible = _loc3_.openBtn.visible = false;
         }
         return _loc3_ as TreeGpNodeModel;
      }
   }
}

