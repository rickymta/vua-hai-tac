package game.modules.world.view
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.world.view.com.GroupInfoItem;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.filter.TransFormLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.MultiLabel;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class GroupSelectWindow extends PopUpWindow
   {
      
      private var selectFocus:UISkin;
      
      public var check:CheckBox;
      
      public var btnOk:Button;
      
      private var listPane:UISprite;
      
      private var selectCampId:int;
      
      private var lbldesc:MultiLabel;
      
      private var townid:int;
      
      public function GroupSelectWindow()
      {
         super(504,297);
         title = Globalization.getString("Globalization.259");
         this.init();
      }
      
      private function init() : void
      {
         var _loc5_:GroupInfoItem = null;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         addToPane(_loc1_);
         _loc1_.setSize(480,125);
         _loc1_.x = 5;
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         addToPane(_loc2_);
         _loc2_.setSize(480,89);
         _loc2_.x = _loc1_.x;
         _loc2_.y = _loc1_.y + _loc1_.height + 5;
         this.selectFocus = UIManager.getUISkin("image_bg_selected");
         this.selectFocus.setSize(109,102);
         this.listPane = new UISprite();
         addToPane(this.listPane);
         this.listPane.x = 18;
         this.listPane.y = 10;
         this.lbldesc = new MultiLabel(452,51,TextFormatLib.format_0xfff5ce_12px);
         this.lbldesc.filters = [FilterLib.glow_0x272727];
         addToPane(this.lbldesc);
         this.lbldesc.x = _loc2_.x + 15;
         this.lbldesc.y = _loc2_.y + 15;
         this.btnOk = new Button(Globalization.queding,null,75);
         addToPane(this.btnOk);
         this.btnOk.x = 218;
         this.btnOk.y = 221;
         var _loc3_:Array = [{"id":9999},{"id":1},{"id":2},{"id":3}];
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = new GroupInfoItem();
            this.listPane.addChild(_loc5_);
            _loc5_.x = _loc4_ * 115;
            _loc5_.setData(_loc3_[_loc4_]);
            _loc5_.addEventListener(MouseEvent.CLICK,this.mouseClick);
            _loc4_++;
         }
         this.btnOk.addEventListener(MouseEvent.CLICK,this.clickOk);
      }
      
      private function clickOk(param1:MouseEvent) : void
      {
         if(this.selectCampId == 9999)
         {
            this.selectCampId = 0;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_WORLD_SETGROUP,[this.selectCampId,this.townid]);
         this.close();
      }
      
      private function selectChange(param1:int) : void
      {
         var _loc2_:GroupInfoItem = this.listPane.getChildAt(param1) as GroupInfoItem;
         _loc2_.handler_selected(this.selectFocus);
         this.refresh(int(_loc2_.getData().id));
      }
      
      private function refresh(param1:int) : void
      {
         var campId:int = param1;
         this.selectCampId = campId;
         this.lbldesc.text = XmlManager.campXml.elements().(@id == campId).@desc;
      }
      
      private function mouseClick(param1:Event) : void
      {
         var _loc2_:DisplayObject = param1.currentTarget as DisplayObject;
         var _loc3_:int = this.listPane.getChildIndex(_loc2_);
         this.selectChange(_loc3_);
      }
      
      override public function show(param1:Object) : void
      {
         this.townid = int(param1);
         this.selectChange(0);
         this.showGuide();
      }
      
      override public function dispose() : void
      {
         this.hideGuide();
         super.dispose();
      }
      
      private function showGuide() : void
      {
         GuideManager.getInstance().getRunningGuide(Step.CHOOSEGROUP,this);
      }
      
      private function hideGuide() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
      }
      
      private function overEvent(param1:Event) : void
      {
         DisplayObject(param1.currentTarget).transform.colorTransform = TransFormLib.light;
      }
      
      private function outEvent(param1:Event) : void
      {
         DisplayObject(param1.currentTarget).transform.colorTransform = TransFormLib.normal;
      }
   }
}

