package mmo.ui.control.tree
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.event.TreeEvent;
   
   public class Tree extends UISprite
   {
      
      protected var gpCodeIdArr:Array = [];
      
      protected var gpDict:Object = {};
      
      protected var gpBtnDict:Object = {};
      
      protected var gpPaneDict:Object = {};
      
      private var gpNodeFactory:ClassFactory;
      
      private var nodeFactory:ClassFactory;
      
      private var nodeH:int;
      
      private var nodeW:int;
      
      protected var selectedSkin:UISkin;
      
      private var focusSkin:UISkin;
      
      private var _selectedNode:TreeNodeModel;
      
      private var _hGap:int;
      
      public var sortFieldName:Array;
      
      public var sortOption:Number = 16;
      
      private var _visibleFouceSkin:Boolean = true;
      
      private var needUpdate:Boolean;
      
      public var canSelectGpBtn:Boolean = true;
      
      public var focusGpBtn:Boolean = true;
      
      public function Tree(param1:ClassFactory = null, param2:ClassFactory = null, param3:int = 22, param4:int = 150)
      {
         super();
         this.nodeH = param3;
         this.nodeW = param4;
         this.gpNodeFactory = param1;
         this.nodeFactory = param2;
         this.gpNodeFactory || (this.gpNodeFactory = new ClassFactory(TreeGpNode));
         this.nodeFactory || (this.nodeFactory = new ClassFactory(TreeNode));
         this.setSelectedSkin(UIManager.getUISkin("list_select"));
         this.setFocusSkin(UIManager.getUISkin("list_select"));
         this.needUpdate = true;
      }
      
      public function get GroupDict() : Object
      {
         return this.gpDict;
      }
      
      public function set hGap(param1:int) : void
      {
         this._hGap = param1;
         this.validateDisplay();
      }
      
      override protected function validateDisplay(param1:int = 0) : void
      {
         this.needUpdate = true;
         super.validateDisplay(param1);
      }
      
      protected function onMouseClickForSkin() : void
      {
      }
      
      public function get hGap() : int
      {
         return this._hGap;
      }
      
      public function set visibleFouceSkin(param1:Boolean) : void
      {
         this.focusSkin.visible = param1;
         this._visibleFouceSkin = param1;
      }
      
      public function get selectedNode() : TreeNodeModel
      {
         return this._selectedNode;
      }
      
      public function setSelectedSkin(param1:UISkin) : void
      {
         if(Boolean(this.selectedSkin) && Boolean(this.selectedSkin.parent))
         {
            this.selectedSkin.parent.removeChild(this.selectedSkin);
         }
         this.selectedSkin = param1;
         this.selectedSkin.setSize(this.nodeW,this.nodeH);
      }
      
      public function setFocusSkin(param1:UISkin) : void
      {
         if(Boolean(this.focusSkin) && Boolean(this.focusSkin.parent))
         {
            this.focusSkin.parent.removeChild(this.focusSkin);
         }
         this.focusSkin = param1;
         this.focusSkin.visible = this._visibleFouceSkin;
         this.focusSkin.setSize(this.nodeW,this.nodeH);
      }
      
      public function addGp(param1:String, param2:Object) : TreeGpNodeModel
      {
         if(this.gpBtnDict[param1])
         {
            trace("组已经存在，重复添加",param1);
            return this.gpBtnDict[param1];
         }
         var _loc3_:TreeGpNodeModel = this.gpNodeFactory.newInstance() as TreeGpNodeModel;
         _loc3_.data = param2;
         _loc3_.nodeId = param1;
         this.gpBtnDict[param1] = _loc3_;
         _loc3_.setCanOpen(false);
         this.addChild(_loc3_);
         var _loc4_:UISprite = new UISprite();
         _loc4_.mouseEnabled = false;
         this.gpPaneDict[param1] = _loc4_;
         _loc3_.addEventListener(MouseEvent.CLICK,this.mouseClick);
         _loc3_.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
         _loc3_.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
         this.gpCodeIdArr.push(param1);
         this.gpDict[param1] = [];
         this.validateDisplay();
         return _loc3_;
      }
      
      protected function mouseOver(param1:MouseEvent) : void
      {
         if(!TreeNodeModel(param1.currentTarget).isParentNode)
         {
            TreeNodeModel(param1.currentTarget).handler_focusIn(this.focusSkin);
         }
         else if(this.focusGpBtn)
         {
            TreeNodeModel(param1.currentTarget).handler_focusIn(this.focusSkin);
         }
      }
      
      protected function mouseOut(param1:MouseEvent) : void
      {
         TreeNodeModel(param1.currentTarget).handler_focusOut();
      }
      
      private function mouseClick(param1:MouseEvent) : void
      {
         var _loc2_:TreeGpNodeModel = TreeGpNodeModel(param1.currentTarget);
         this.openGp(_loc2_.nodeId);
      }
      
      public function closeAllGpNode() : void
      {
         var _loc1_:String = null;
         var _loc2_:TreeGpNodeModel = null;
         var _loc3_:UISprite = null;
         for(_loc1_ in this.gpBtnDict)
         {
            _loc2_ = this.gpBtnDict[_loc1_] as TreeGpNodeModel;
            _loc3_ = this.gpPaneDict[_loc2_.nodeId];
            if(_loc2_.isOpen)
            {
               _loc2_.isOpen = false;
               this.showTreePane(_loc3_,_loc2_.isOpen);
               this.needUpdate = true;
            }
         }
         this.nowUpdateUI();
      }
      
      public function openGp(param1:String) : void
      {
         var _loc2_:TreeGpNodeModel = this.gpBtnDict[param1];
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:UISprite = this.gpPaneDict[_loc2_.nodeId];
         if(_loc3_.numChildren != 0)
         {
            _loc2_.isOpen = !_loc2_.isOpen;
            this.showTreePane(_loc3_,_loc2_.isOpen);
            this.needUpdate = true;
         }
         this.nowUpdateUI();
         if(this.canSelectGpBtn)
         {
            this._selectedNode = _loc2_;
            _loc2_.handler_selected(this.selectedSkin);
         }
         this.dispatchEvent(new TreeEvent(TreeEvent.TreeGpBtn_Click,this.selectedNode));
      }
      
      override protected function updateDisplay() : void
      {
         var _loc2_:TreeGpNodeModel = null;
         var _loc3_:UISprite = null;
         var _loc4_:TreeGpNodeModel = null;
         var _loc5_:UISprite = null;
         var _loc6_:Array = null;
         var _loc7_:TreeNodeModel = null;
         var _loc8_:int = 0;
         if(!this.needUpdate)
         {
            return;
         }
         this.needUpdate = false;
         var _loc1_:int = 0;
         while(_loc1_ < this.gpCodeIdArr.length)
         {
            _loc2_ = this.gpBtnDict[this.gpCodeIdArr[_loc1_]];
            _loc3_ = this.gpPaneDict[this.gpCodeIdArr[_loc1_]];
            if(_loc1_)
            {
               _loc4_ = this.gpBtnDict[this.gpCodeIdArr[_loc1_ - 1]];
               _loc5_ = this.gpPaneDict[this.gpCodeIdArr[_loc1_ - 1]];
               if(_loc4_.isOpen)
               {
                  _loc6_ = this.gpDict[_loc4_.nodeId];
                  _loc7_ = _loc6_[_loc6_.length - 1];
                  _loc8_ = !_loc7_ ? int(_loc5_.height) : int(_loc7_.y + this.nodeH);
                  _loc2_.y = _loc5_.y + _loc8_ + this.hGap;
               }
               else
               {
                  _loc5_.parent && removeChild(_loc5_);
                  _loc2_.y = _loc4_.y + this.nodeH + this.hGap;
               }
            }
            else
            {
               _loc2_.y = 0;
            }
            _loc3_.x = _loc2_.x + 20;
            _loc3_.y = _loc2_.y + this.nodeH + this.hGap;
            this.updateGp(this.gpCodeIdArr[_loc1_]);
            _loc1_++;
         }
      }
      
      public function addToGp(param1:String, param2:String, param3:Object, param4:Boolean = true) : TreeNodeModel
      {
         var _loc5_:TreeNodeModel = this.nodeFactory.newInstance() as TreeNodeModel;
         _loc5_.data = param3;
         _loc5_.nodeId = param2;
         _loc5_.isGet = param4;
         if(!param4)
         {
            _loc5_.filters = [FilterLib.enbaleFilter];
         }
         _loc5_.parentId = param1;
         UISprite(this.gpPaneDict[param1]).addChild(_loc5_);
         this.gpDict[param1].push(_loc5_);
         TreeGpNodeModel(this.gpBtnDict[param1]).setCanOpen(true);
         _loc5_.addEventListener(MouseEvent.CLICK,this.onNodeClick);
         _loc5_.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
         _loc5_.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
         this.validateDisplay();
         return _loc5_;
      }
      
      public function chkGp(param1:String) : Boolean
      {
         return this.gpDict[param1] != null;
      }
      
      public function clearGp(param1:String, param2:Boolean = false) : void
      {
         var _loc4_:TreeNodeModel = null;
         var _loc5_:TreeGpNodeModel = null;
         var _loc3_:Array = this.gpDict[param1];
         for each(_loc4_ in _loc3_)
         {
            UISprite(this.gpPaneDict[param1]).removeChild(_loc4_);
            this.checkSelectedNode(_loc4_);
            _loc4_.dispose();
         }
         if(param2)
         {
            _loc5_ = this.gpBtnDict[param1];
            if(_loc5_)
            {
               this.removeChild(this.gpBtnDict[param1]);
               this.showTreePane(this.gpPaneDict[param1],false);
               this.gpCodeIdArr.splice(this.gpCodeIdArr.indexOf(_loc5_.nodeId),1);
               delete this.gpDict[param1];
               delete this.gpBtnDict[param1];
               delete this.gpPaneDict[param1];
               _loc5_.dispose();
            }
         }
         else
         {
            this.gpDict[param1] = [];
            TreeGpNodeModel(this.gpBtnDict[param1]).setCanOpen(false);
            this.showTreePane(this.gpPaneDict[param1],false);
         }
         this.validateDisplay();
      }
      
      private function showTreePane(param1:DisplayObject, param2:Boolean = true) : void
      {
         if(param2)
         {
            !param1.parent && addChild(param1);
         }
         else
         {
            param1.parent && this.removeChild(param1);
         }
      }
      
      public function getNodeByGp(param1:String, param2:String) : TreeNodeModel
      {
         var _loc3_:TreeNodeModel = null;
         for each(_loc3_ in this.gpDict[param1])
         {
            if(_loc3_.nodeId == param2)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function getHeight(param1:String, param2:String) : int
      {
         var _loc3_:int = 0;
         var _loc4_:TreeGpNodeModel = this.gpBtnDict[param1];
         var _loc5_:TreeNodeModel = this.getNodeByGp(param1,param2) as TreeNodeModel;
         _loc3_ += _loc4_.y;
         return int(_loc3_ + _loc5_.y);
      }
      
      private function onNodeClick(param1:Event) : void
      {
         this._selectedNode = TreeNodeModel(param1.currentTarget);
         TreeNodeModel(param1.currentTarget).handler_selected(this.selectedSkin);
         this.dispatchEvent(new TreeEvent(TreeEvent.TreeItemNode_Click,this._selectedNode));
      }
      
      public function updateNode(param1:String, param2:Object, param3:String = null) : void
      {
         var _loc4_:TreeNodeModel = null;
         if(param3)
         {
            _loc4_ = this.getNodeByGp(param3,param1);
         }
         else
         {
            _loc4_ = this.gpBtnDict[param1];
         }
         _loc4_.data = param2;
      }
      
      public function selectNodeByGp(param1:String, param2:String) : void
      {
         var _loc6_:UISprite = null;
         var _loc3_:Array = this.gpDict[param1];
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:TreeNodeModel = this.getNodeByGp(param1,param2) as TreeNodeModel;
         if(!_loc4_)
         {
            return;
         }
         var _loc5_:TreeGpNodeModel = this.gpBtnDict[param1] as TreeGpNodeModel;
         if(!_loc5_.isOpen)
         {
            _loc6_ = this.gpPaneDict[_loc5_.nodeId];
            _loc5_.isOpen = !_loc5_.isOpen;
            this.showTreePane(_loc6_,_loc5_.isOpen);
            this.needUpdate = true;
         }
         this.nowUpdateUI();
         _loc4_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      public function delFromGp(param1:String, param2:String) : void
      {
         var _loc5_:TreeNodeModel = null;
         var _loc3_:Array = this.gpDict[param1];
         var _loc4_:Boolean = false;
         for each(_loc5_ in _loc3_)
         {
            if(_loc5_.nodeId == param2)
            {
               UISprite(this.gpPaneDict[param1]).removeChild(_loc5_);
               _loc3_.splice(_loc3_.indexOf(_loc5_),1);
               this.checkSelectedNode(_loc5_);
               _loc5_.dispose();
               _loc4_ = true;
               break;
            }
         }
         if(!_loc4_)
         {
            return;
         }
         if(this.gpDict[param1].length == 0)
         {
            TreeGpNodeModel(this.gpBtnDict[param1]).setCanOpen(false);
            this.showTreePane(this.gpPaneDict[param1],false);
         }
         this.validateDisplay();
      }
      
      private function checkSelectedNode(param1:TreeNodeModel) : void
      {
         if(param1 == this._selectedNode)
         {
            this.selectedSkin.parent && this.selectedSkin.parent.removeChild(this.selectedSkin);
            this._selectedNode = null;
         }
      }
      
      public function delAllById(param1:String) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in this.gpDict)
         {
            this.delFromGp(_loc2_,_loc2_);
         }
      }
      
      public function clearAll() : void
      {
         var _loc1_:UISprite = null;
         for each(_loc1_ in this.gpBtnDict)
         {
            if(_loc1_.parent)
            {
               _loc1_.parent.removeChild(_loc1_);
            }
            _loc1_.dispose();
         }
         for each(_loc1_ in this.gpPaneDict)
         {
            if(_loc1_.parent)
            {
               _loc1_.parent.removeChild(_loc1_);
            }
            _loc1_.dispose();
         }
         while(this.numChildren > 0)
         {
            _loc1_ = this.removeChildAt(0) as UISprite;
            _loc1_.dispose();
         }
         this.gpCodeIdArr = [];
         this.gpDict = {};
         this.gpBtnDict = {};
         this.gpPaneDict = {};
         this.focusSkin.parent && this.focusSkin.parent.removeChild(this.focusSkin);
         this.selectedSkin.parent && this.selectedSkin.parent.removeChild(this.selectedSkin);
         this._selectedNode = null;
      }
      
      override public function dispose() : void
      {
         this.clearAll();
         super.dispose();
      }
      
      private function updateGp(param1:String) : void
      {
         var _loc2_:Array = this.gpDict[param1];
         if(this.sortFieldName != null)
         {
            _loc2_.sortOn(this.sortFieldName,this.sortOption);
         }
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            TreeNodeModel(_loc2_[_loc3_]).y = _loc3_ * (this.nodeH + this.hGap);
            _loc3_++;
         }
      }
   }
}

