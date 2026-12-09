package game.modules.worldboss.mediator
{
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.world.utils.GroupType;
   import game.modules.worldboss.data.BossInfo;
   import game.modules.worldboss.view.WorldBossRankPane;
   import game.modules.worldboss.view.com.ItemName;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.ui.event.ButtonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WorldBossRankPaneMediator extends PirateMediator
   {
      
      public static var Name:String = "WorldBossRankPaneMediator";
      
      public function WorldBossRankPaneMediator(param1:String = null, param2:Object = null)
      {
         super(Name,param2);
         this.getView().btnCamp.addEventListener(ButtonEvent.Button_turnOn,this.mouseClickGpButton);
         this.getView().btnPersonal.addEventListener(ButtonEvent.Button_turnOn,this.mouseClickGpButton);
         this.getView().btnHide.addEventListener(MouseEvent.CLICK,this.clickShowButton);
         this.getView().btnOpen.addEventListener(MouseEvent.CLICK,this.clickShowButton);
         this.getView().addEventListener(ModuleEvent.modulePart_Show,this.showHandler);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      private function showHandler(param1:ModuleEvent) : void
      {
         var event:ModuleEvent = param1;
         this.initList();
         this.updatePos();
         this.updateList();
         this.updateMy();
         this.updateGroupList(false);
         super.checkDataAvialable(function():void
         {
            getView().lblName.text = MainData.getInstance().userData.uname;
         });
         this.showPane(true);
         this.getView().btnPersonal.isCheck = true;
         this.getView().btnOpen.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      private function initList() : void
      {
         var _loc4_:ItemName = null;
         var _loc1_:int = 0;
         var _loc2_:int = 70;
         var _loc3_:int = 0;
         while(_loc3_ < 10)
         {
            _loc4_ = new ItemName();
            _loc4_.x = _loc1_;
            _loc4_.y = _loc2_ + _loc3_ * 22;
            _loc4_.mouseEnabled = true;
            this.getView().list.push(_loc4_);
            _loc3_++;
         }
      }
      
      private function updateMy() : void
      {
         this.getView().lblValue.text = BossInfo.ins().myAttackHp + " (" + BossInfo.ins().getproportion(BossInfo.ins().myAttackHp) + "%)";
      }
      
      private function updatePos() : void
      {
         this.getView().x = Core.stgW - 240;
         this.getView().y = 180;
      }
      
      private function clickShowButton(param1:Event) : void
      {
         this.showPane(param1.currentTarget == this.getView().btnOpen);
      }
      
      private function removeList() : void
      {
         var _loc2_:UISprite = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.getView().list.length)
         {
            _loc2_ = this.getView().list[_loc1_];
            if(_loc2_.parent)
            {
               _loc2_.parent.removeChild(_loc2_);
            }
            _loc1_++;
         }
      }
      
      private function clearList() : void
      {
         var _loc2_:UISprite = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.getView().list.length)
         {
            _loc2_ = this.getView().list[_loc1_];
            _loc2_.parent.removeChild(_loc2_);
            _loc2_.dispose();
            _loc1_++;
         }
         this.getView().list = [];
      }
      
      public function updateGroupList(param1:Boolean) : void
      {
         if(!this.getView().pane2.visible)
         {
            return;
         }
         if(param1)
         {
            this.getView().proWest.updateProgress(0);
            this.getView().proNorth.updateProgress(0);
            this.getView().proSouth.updateProgress(0);
         }
         var _loc2_:int = int(BossInfo.ins().attack_group[GroupType.xihai]);
         this.getView().proWest.updateProgressByVal(_loc2_,BossInfo.ins().max_hp,true);
         this.getView().proWest.labelText = BossInfo.ins().getproportion(_loc2_) + "%";
         this.getView().valuelbl1.text = _loc2_.toString();
         var _loc3_:int = int(BossInfo.ins().attack_group[GroupType.nanhai]);
         this.getView().proNorth.updateProgressByVal(_loc3_,BossInfo.ins().max_hp,true);
         this.getView().proNorth.labelText = BossInfo.ins().getproportion(_loc3_) + "%";
         this.getView().valuelbl2.text = _loc3_.toString();
         var _loc4_:int = int(BossInfo.ins().attack_group[GroupType.beihai]);
         this.getView().proSouth.updateProgressByVal(_loc4_,BossInfo.ins().max_hp,true);
         this.getView().proSouth.labelText = BossInfo.ins().getproportion(_loc4_) + "%";
         this.getView().valuelbl3.text = _loc4_.toString();
      }
      
      public function updateList() : void
      {
         var _loc4_:ItemName = null;
         this.removeList();
         var _loc1_:int = 0;
         var _loc2_:int = 70;
         BossInfo.ins().attack_list.sortOn("attack_hp",Array.NUMERIC | Array.DESCENDING);
         var _loc3_:int = 0;
         while(_loc3_ < BossInfo.ins().attack_list.length)
         {
            _loc4_ = this.getView().list[_loc3_];
            if(!_loc4_)
            {
               break;
            }
            this.getView().getPane1().addChild(_loc4_);
            _loc4_.setdata(BossInfo.ins().attack_list[_loc3_],_loc3_);
            _loc3_++;
         }
      }
      
      public function showPane(param1:Boolean) : void
      {
         if(param1)
         {
            this.getView().btnHide.visible = true;
            this.getView().btnOpen.visible = false;
         }
         else
         {
            this.getView().btnHide.visible = false;
            this.getView().btnOpen.visible = true;
         }
         this.playEffect(param1);
      }
      
      private function makePic() : Bitmap
      {
         this.getView().removeChild(this.getView().btnHide);
         this.getView().removeChild(this.getView().btnOpen);
         var _loc1_:BitmapData = new BitmapData(this.getView().width,this.getView().height,true,0);
         var _loc2_:Rectangle = this.getView().getBounds(this.getView());
         var _loc3_:Matrix = new Matrix();
         _loc3_.ty = _loc2_.y * -1;
         _loc1_.draw(this.getView(),_loc3_);
         this.getView().addChild(this.getView().btnHide);
         this.getView().addChild(this.getView().btnOpen);
         var _loc4_:Bitmap = new Bitmap(_loc1_);
         _loc4_.y = _loc2_.y;
         return _loc4_;
      }
      
      public function playEffect(param1:Boolean) : void
      {
         var dx:int = 0;
         var isShow:Boolean = param1;
         if(this.getView().showPic)
         {
            return;
         }
         this.getView().btnOpen.mouseEnabled = false;
         this.getView().btnHide.mouseEnabled = false;
         this.getView().contentPane.visible = true;
         this.getView().showPic = this.makePic();
         this.getView().addChildAt(this.getView().showPic,0);
         if(isShow)
         {
            this.getView().showPic.x = this.getView().showPic.width;
            dx = 0;
         }
         else
         {
            dx = this.getView().showPic.width;
            this.getView().showPic.x = 0;
         }
         this.getView().contentPane.visible = false;
         TweenLite.to(this.getView().showPic,0.3,{
            "x":dx,
            "onComplete":function():void
            {
               getView().showPic.parent && getView().showPic.parent.removeChild(getView().showPic);
               getView().showPic = null;
               getView().btnOpen.mouseEnabled = true;
               getView().btnHide.mouseEnabled = true;
               if(isShow)
               {
                  getView().contentPane.visible = true;
               }
               else
               {
                  getView().contentPane.visible = false;
               }
            }
         });
      }
      
      private function mouseClickGpButton(param1:Event) : void
      {
         var _loc2_:int = this.getView().btnPersonal.isCheck ? 0 : 1;
         this.changePane(_loc2_);
      }
      
      public function changePane(param1:int) : void
      {
         this.getView().pane1.visible = false;
         this.getView().pane2.visible = false;
         if(param1 == 0)
         {
            this.getView().pane1.visible = true;
         }
         else
         {
            this.getView().pane2.visible = true;
            this.updateGroupList(true);
         }
      }
      
      public function getView() : WorldBossRankPane
      {
         return this.getViewComponent() as WorldBossRankPane;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               if(this.getView().isShow)
               {
                  this.updatePos();
               }
               break;
            case NoticeConst.SC_WORLDBOSS_UPDATE:
               this.updateGroupList(true);
               this.updateList();
               this.updateMy();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.SC_WORLDBOSS_UPDATE];
      }
   }
}

