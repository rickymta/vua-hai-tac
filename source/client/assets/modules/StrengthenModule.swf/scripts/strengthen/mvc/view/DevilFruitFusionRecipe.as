package strengthen.mvc.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.ui.Keyboard;
   import game.events.BaseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tree.TreeNodeModel;
   import mmo.ui.control.tree.treeStyle2.Tree3;
   import mmo.ui.control.tree.treeStyle2.TreeGpNode4;
   import mmo.ui.control.tree.treeStyle2.TreeNode4;
   import mmo.ui.event.TreeEvent;
   import util.Globalization;
   
   public class DevilFruitFusionRecipe extends UISprite
   {
      
      public static const DEVILFRUITFUSIONRECIPE:String = "DevilFruitFusionRecipe";
      
      private var pane_bg:UISkin;
      
      public var title:Label;
      
      private var sc:ScrollPane;
      
      private var sprite:Sprite;
      
      private var tree:Tree3;
      
      private var searchTF:TextField;
      
      private var btn_search:Button;
      
      public function DevilFruitFusionRecipe()
      {
         super();
         this.pane_bg = UIManager.getUISkin("pane_bg");
         this.pane_bg.y = 5;
         this.pane_bg.setSize(180,416);
         addChild(this.pane_bg);
         this.title = new Label(Globalization.getString("expeditionWorld.104"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = TextFieldAutoSize.CENTER;
         this.title.x = 1;
         this.title.y = 5;
         this.title.width = 170;
         this.title.height = 20;
         addChild(this.title);
         var _loc1_:Label = new Label(Globalization.getString("devilFruitFusionRecipe.3"),TextFormatLib.white_12px);
         addChild(_loc1_);
         _loc1_.x = 5;
         _loc1_.y = 28;
         var _loc2_:UISkin = UIManager.getUISkin("pane_normal");
         addChild(_loc2_);
         _loc2_.x = 15;
         _loc2_.y = 47;
         _loc2_.setSize(100,22);
         this.searchTF = new TextField();
         this.searchTF.x = 15;
         this.searchTF.y = 49;
         this.searchTF.type = TextFieldType.INPUT;
         this.searchTF.defaultTextFormat = TextFormatLib.format_0xFFB932_12px_center;
         this.searchTF.width = 100;
         this.searchTF.height = 20;
         addChild(this.searchTF);
         this.searchTF.text = Globalization.getString("devilFruitFusionRecipe.2");
         this.searchTF.maxChars = 7;
         this.searchTF.addEventListener(MouseEvent.MOUSE_DOWN,this.onSearchTFHandler);
         this.searchTF.addEventListener(KeyboardEvent.KEY_DOWN,this.onSearchKeyHandler);
         this.searchTF.filters = [FilterLib.enbaleFilter];
         this.btn_search = new Button(Globalization.getString("devilFruitFusionRecipe.4"),null,50,UIManager.getMultiUISkin("btn_topMenu"));
         addChild(this.btn_search);
         this.btn_search.x = 119;
         this.btn_search.y = 48;
         this.btn_search.addEventListener(MouseEvent.CLICK,this.onSearchHandler);
         this.sc = new ScrollPane(175,333);
         this.sc.x = -3;
         this.sc.y = 72;
         addChild(this.sc);
         this.sprite = new Sprite();
         this.sc.addToPane(this.sprite);
         this.tree = new Tree3(new ClassFactory(TreeGpNode4),new ClassFactory(TreeNode4),20,140);
         this.tree.x = 15;
         this.tree.canSelectGpBtn = false;
         this.tree.addEventListener(TreeEvent.TreeItemNode_Click,this.onTreeClickHandler);
         this.sprite.addChild(this.tree);
         this.sc.updateUI();
         this.setDevilFruitList();
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.onStageClickHandler);
      }
      
      protected function onSearchKeyHandler(param1:KeyboardEvent) : void
      {
         var _loc2_:String = null;
         if(param1.keyCode == Keyboard.ENTER)
         {
            _loc2_ = this.searchTF.text;
            this.setSearchFruitList(_loc2_);
         }
      }
      
      protected function onStageClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Object = param1.target;
         if(_loc2_ != this.searchTF)
         {
            if(this.searchTF.text == "")
            {
               this.searchTF.text = Globalization.getString("devilFruitFusionRecipe.2");
               this.searchTF.filters = [FilterLib.enbaleFilter];
            }
         }
      }
      
      protected function onSearchTFHandler(param1:Event) : void
      {
         if(this.searchTF.text == Globalization.getString("devilFruitFusionRecipe.2"))
         {
            this.searchTF.text = "";
            this.searchTF.filters = null;
         }
      }
      
      protected function onSearchHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = this.searchTF.text;
         this.setSearchFruitList(_loc2_);
      }
      
      public function onTreeClickHandler(param1:TreeEvent) : void
      {
         dispatchEvent(new BaseEvent(DevilFruitFusionRecipe.DEVILFRUITFUSIONRECIPE,this.tree.selectedNode.nodeId));
      }
      
      public function setDevilFruitList() : void
      {
         var _loc3_:XML = null;
         this.tree.clearAll();
         this.tree.addGp("1",Globalization.getString("expeditionWorld.105"));
         this.tree.addGp("2",Globalization.getString("expeditionWorld.106"));
         var _loc1_:XMLList = XmlManager.daimonapple_fuse.children();
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length())
         {
            _loc3_ = _loc1_[_loc2_];
            this.tree.addToGp(_loc3_.@type,"" + _loc3_.@id,_loc3_.@name);
            _loc2_++;
         }
      }
      
      public function setSearchFruitList(param1:String) : void
      {
         var _loc7_:XML = null;
         var _loc8_:String = null;
         var _loc9_:TreeNodeModel = null;
         this.tree.clearAll();
         this.tree.addGp("1",Globalization.getString("expeditionWorld.105"));
         this.tree.addGp("2",Globalization.getString("expeditionWorld.106"));
         var _loc2_:XMLList = XmlManager.daimonapple_fuse.children();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length())
         {
            _loc7_ = _loc2_[_loc3_];
            _loc8_ = _loc7_.@name;
            if(_loc8_.search(param1) != -1 || param1 == "")
            {
               this.tree.addToGp(_loc7_.@type,"" + _loc7_.@id,_loc7_.@name);
            }
            _loc3_++;
         }
         var _loc4_:int = 0;
         var _loc5_:int = this.tree.GroupDict[1] != null ? int(this.tree.GroupDict[1].length) : 0;
         var _loc6_:int = this.tree.GroupDict[2] != null ? int(this.tree.GroupDict[2].length) : 0;
         _loc4_ = _loc5_ + _loc6_;
         if(_loc4_ <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("devilFruitFusionRecipe.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc6_ > 0)
         {
            _loc9_ = this.tree.GroupDict[2][0];
            this.tree.selectNodeByGp("2",_loc9_.nodeId);
         }
         if(_loc5_ > 0)
         {
            _loc9_ = this.tree.GroupDict[1][0];
            this.tree.selectNodeByGp("1",_loc9_.nodeId);
         }
      }
   }
}

