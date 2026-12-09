package teamguildchallenge.view
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.group.HeroDataUtil;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.ICanDragable;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import teamguildchallenge.proxy.TeamGuildChallengeProxy;
   
   public class TeamChallengeChangeOrderItem extends ItemRender implements IDropable, ICanDragable
   {
      
      private var nameLabel:Label;
      
      private var serverNameLabel:Label;
      
      private var iconParent:Sprite;
      
      private var bg:Sprite;
      
      private var titleParent:Sprite;
      
      public function TeamChallengeChangeOrderItem()
      {
         var _loc1_:DisplayObject = null;
         super();
         this.mouseChildren = false;
         this.bg = new Sprite();
         this.bg.graphics.beginFill(16777215,0.3);
         this.bg.graphics.drawRect(0,0,100,145);
         this.bg.graphics.endFill();
         this.bg.mouseChildren = this.bg.mouseEnabled = false;
         addChild(_loc1_ = UIManager.getUISkin("black_bg3"));
         (_loc1_ as UISkin).setSize(100,145);
         _loc1_.x = 2;
         _loc1_.y = 0;
         addChild(this.titleParent = new Sprite());
         this.titleParent.x = 20;
         this.titleParent.y = 5;
         addChild(_loc1_ = UIManager.getUISkin("line2"));
         (_loc1_ as UISkin).setSize(100,2);
         _loc1_.x = 2;
         _loc1_.y = 40;
         addChild(_loc1_ = UIManager.getUISkin("TeamChallengeIcon8"));
         _loc1_.x = 15;
         _loc1_.y = 45;
         addChild(this.iconParent = new Sprite());
         this.iconParent.mouseChildren = this.iconParent.mouseEnabled = false;
         this.iconParent.x = 25;
         this.iconParent.y = 55;
         addChild(this.nameLabel = new Label("",TextFormatLib.format_0xffb932_12px_center));
         this.nameLabel.x = 50;
         this.nameLabel.y = 120;
         this.nameLabel.autoSize = TextFieldAutoSize.CENTER;
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         var sprite:DragSprite = null;
         var htid:int = 0;
         var imgUrl:String = null;
         var headerImg:Icon = null;
         var event:MouseEvent = param1;
         sprite = new DragSprite();
         htid = int(data.utid);
         imgUrl = XmlManager.roleConf.role.(@id == htid)[0].@icon;
         headerImg = new Icon();
         headerImg.setData(UrlManager.getUserHeadUrl(imgUrl));
         sprite.addChild(headerImg);
         sprite.data = data;
         sprite.sourceSp = this;
         sprite.x = Core.mainView.mouseX - (sprite.width >> 1);
         sprite.y = Core.mainView.mouseY - (sprite.height >> 1);
         sprite.mouseChildren = sprite.mouseEnabled = false;
         DragManager.setDefaultDropHandler(this.setDefaultDropHandler);
         DragManager.setDefaultOverHandler(this.setDefaultOverHandler);
         DragManager.dragBase.addChild(sprite);
         DragManager.startDrag(sprite);
      }
      
      private function setDefaultOverHandler() : void
      {
      }
      
      private function setDefaultDropHandler() : void
      {
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         super.setData(param1,param2);
         this.doSetData(param1);
      }
      
      public function doSetData(param1:Object) : void
      {
         this.data = param1;
         while(this.titleParent.numChildren != 0)
         {
            this.titleParent.removeChildAt(0);
         }
         var _loc2_:int = this.proxy.usersForOprate.indexOf(param1);
         var _loc3_:Array = ["TeamChallengeIcon9","TeamChallengeIcon10","TeamChallengeIcon11"];
         this.titleParent.addChild(UIManager.getUISkin(_loc3_[_loc2_]));
         while(this.iconParent.numChildren != 0)
         {
            this.iconParent.removeChildAt(0);
         }
         var _loc4_:XML = XmlManager.roleConfHash[param1.utid];
         var _loc5_:String = HeroDataUtil.indexHeroSmallHeadImgBytid(int(_loc4_.@htid));
         var _loc6_:Icon = new Icon();
         _loc6_.setData(UrlManager.getUserHeadUrl(_loc5_));
         _loc6_.setData(UrlManager.getHeroUrl(_loc5_));
         this.iconParent.addChild(_loc6_);
         this.nameLabel.text = param1.uname;
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:TeamChallengeChangeOrderItem = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Object = null;
         if(!param2 || !param2.data)
         {
            return;
         }
         if(param2.data == this.data)
         {
            if(param1 == DragManager.DROP)
            {
               param2.dragOver();
            }
            return;
         }
         switch(param1)
         {
            case DragManager.OVER:
               addChild(this.bg);
               break;
            case DragManager.OUT:
               this.bg.parent && removeChild(this.bg);
               break;
            case DragManager.DROP:
               _loc4_ = param2.sourceSp as TeamChallengeChangeOrderItem;
               _loc5_ = param2.data;
               _loc6_ = this.proxy.usersForOprate.indexOf(_loc5_);
               _loc7_ = this.proxy.usersForOprate.indexOf(data);
               _loc8_ = this.data;
               this.bg.parent && removeChild(this.bg);
               param2.dragOver();
               this.proxy.usersForOprate[_loc6_] = _loc8_;
               this.proxy.usersForOprate[_loc7_] = _loc5_;
               this.doSetData(_loc5_);
               _loc4_.doSetData(_loc8_);
               this.dispatchEvent(new Event("onTeamChallengeChangeOrder",true));
         }
      }
      
      public function dragOver() : void
      {
      }
      
      public function get proxy() : TeamGuildChallengeProxy
      {
         return AppFacade.instance.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
      }
   }
}

