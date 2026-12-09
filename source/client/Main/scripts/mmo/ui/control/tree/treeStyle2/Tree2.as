package mmo.ui.control.tree.treeStyle2
{
   import game.manager.UIManager;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.tree.Tree;
   import mmo.ui.control.tree.TreeGpNodeModel;
   import mmo.ui.control.tree.TreeNodeModel;
   
   public class Tree2 extends Tree
   {
      
      public var allGpNode:TreeGpNode2;
      
      public function Tree2(param1:ClassFactory = null, param2:ClassFactory = null, param3:int = 20, param4:int = 100)
      {
         super(param1,param2,param3,param4);
         this.setSelectedSkin(UIManager.getUISkin("select_mask"));
         this.setFocusSkin(UIManager.getUISkin("text_bg_4_select"));
         this.hGap = 10;
      }
      
      override public function addGp(param1:String, param2:Object) : TreeGpNodeModel
      {
         var _loc3_:TreeGpNode2 = super.addGp(param1,param2) as TreeGpNode2;
         _loc3_.mouseChildren = false;
         _loc3_.useHandCursor = _loc3_.buttonMode = true;
         if(param1 == "all")
         {
            _loc3_.setCanOpen(true);
            _loc3_.closeBtn.visible = _loc3_.openBtn.visible = false;
            this.allGpNode = _loc3_;
         }
         return _loc3_ as TreeGpNodeModel;
      }
      
      override public function addToGp(param1:String, param2:String, param3:Object, param4:Boolean = true) : TreeNodeModel
      {
         var _loc5_:TreeNodeModel = super.addToGp(param1,param2,param3,param4);
         _loc5_.mouseChildren = false;
         _loc5_.useHandCursor = _loc5_.buttonMode = true;
         return _loc5_;
      }
   }
}

