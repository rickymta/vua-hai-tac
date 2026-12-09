package game.modules.guildClub.mediator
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
   import game.modules.guildClub.command.GuildClubCommand;
   import game.modules.guildClub.proxy.GuildClubProxy;
   import game.modules.guildClub.view.guildDefend.GuildDefendRankPane;
   import game.modules.worldboss.view.com.ItemName;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GuildDefendRankMediator extends PirateMediator
   {
      
      public static var NAME:String = "game.modules.guildClub.mediator.GuildDefendRankMediator";
      
      private var _view:GuildDefendRankPane;
      
      public function GuildDefendRankMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._view = param1 as GuildDefendRankPane;
         this._view.btnHide.addEventListener(MouseEvent.CLICK,this.clickShowButton);
         this._view.btnOpen.addEventListener(MouseEvent.CLICK,this.clickShowButton);
         this._view.addEventListener(ModuleEvent.modulePart_Show,this.showHandler);
      }
      
      private function showHandler(param1:ModuleEvent) : void
      {
         this.initList();
         this.updatePos();
         this._view.lblValue.text = "";
         this.showPane(true);
         this._view.btnPersonal.isCheck = true;
         this._view.btnOpen.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         sendNotification(NoticeConst.CS_GUILD_DEFEND_RANK);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GUILD_DEFEND_RANK,GuildClubCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GUILD_DEFEND_RANK);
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
            this._view.list.push(_loc4_);
            _loc3_++;
         }
      }
      
      private function updatePos() : void
      {
         this._view.x = Core.stgW - 240;
         this._view.y = 180;
      }
      
      private function clickShowButton(param1:Event) : void
      {
         this.showPane(param1.currentTarget == this._view.btnOpen);
      }
      
      private function removeList() : void
      {
         var _loc2_:UISprite = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._view.list.length)
         {
            _loc2_ = this._view.list[_loc1_];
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
         while(_loc1_ < this._view.list.length)
         {
            _loc2_ = this._view.list[_loc1_];
            _loc2_.parent.removeChild(_loc2_);
            _loc2_.dispose();
            _loc1_++;
         }
         this._view.list = [];
      }
      
      public function updateList(param1:Object, param2:Boolean = true) : void
      {
         var _loc5_:Array = null;
         var _loc8_:ItemName = null;
         this.removeList();
         var _loc3_:int = 0;
         var _loc4_:int = 70;
         if(this._view.btnPersonal.isCheck)
         {
            _loc5_ = param1.userRank;
         }
         else
         {
            _loc5_ = param1.guildRank;
         }
         if(!_loc5_)
         {
            return;
         }
         _loc5_.sortOn("damage",Array.NUMERIC | Array.DESCENDING);
         var _loc6_:int = int(_loc5_.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc8_ = this._view.list[_loc7_];
            if(!_loc8_)
            {
               break;
            }
            this._view.getPane1().addChild(_loc8_);
            _loc8_.setGuildDefendRank(_loc5_[_loc7_],_loc7_);
            _loc7_++;
         }
         if(!param2)
         {
            return;
         }
         if(param1.hasOwnProperty("mydamage"))
         {
            this._view.lblValue.text = param1.mydamage;
         }
      }
      
      public function showPane(param1:Boolean) : void
      {
         if(param1)
         {
            this._view.btnHide.visible = true;
            this._view.btnOpen.visible = false;
         }
         else
         {
            this._view.btnHide.visible = false;
            this._view.btnOpen.visible = true;
         }
         this.playEffect(param1);
      }
      
      private function makePic() : Bitmap
      {
         this._view.removeChild(this._view.btnHide);
         this._view.removeChild(this._view.btnOpen);
         var _loc1_:BitmapData = new BitmapData(this._view.width,this._view.height,true,0);
         var _loc2_:Rectangle = this._view.getBounds(this._view);
         var _loc3_:Matrix = new Matrix();
         _loc3_.ty = _loc2_.y * -1;
         _loc1_.draw(this._view,_loc3_);
         this._view.addChild(this._view.btnHide);
         this._view.addChild(this._view.btnOpen);
         var _loc4_:Bitmap = new Bitmap(_loc1_);
         _loc4_.y = _loc2_.y;
         return _loc4_;
      }
      
      public function playEffect(param1:Boolean) : void
      {
         var dx:int = 0;
         var isShow:Boolean = param1;
         if(this._view.showPic)
         {
            return;
         }
         this._view.btnOpen.mouseEnabled = false;
         this._view.btnHide.mouseEnabled = false;
         this._view.contentPane.visible = true;
         this._view.showPic = this.makePic();
         this._view.addChildAt(this._view.showPic,0);
         if(isShow)
         {
            this._view.showPic.x = this._view.showPic.width;
            dx = 0;
         }
         else
         {
            dx = this._view.showPic.width;
            this._view.showPic.x = 0;
         }
         this._view.contentPane.visible = false;
         TweenLite.to(this._view.showPic,0.3,{
            "x":dx,
            "onComplete":function():void
            {
               _view.showPic.parent && _view.showPic.parent.removeChild(_view.showPic);
               _view.showPic = null;
               _view.btnOpen.mouseEnabled = true;
               _view.btnHide.mouseEnabled = true;
               if(isShow)
               {
                  _view.contentPane.visible = true;
               }
               else
               {
                  _view.contentPane.visible = false;
               }
            }
         });
      }
      
      public function changePane(param1:int) : void
      {
         var _loc2_:GuildClubProxy = facade.retrieveProxy(GuildClubProxy.NAME) as GuildClubProxy;
         this.updateList(_loc2_.guildDefendRankData);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:GuildClubProxy = null;
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               if(this._view.isShow)
               {
                  this.updatePos();
               }
               break;
            case NoticeConst.SC_GUILD_DEFEND_RANK:
               this.updateList(param1.getBody());
               break;
            case NoticeConst.SC_GUILD_DEFEND_MY_RANK:
               _loc2_ = facade.retrieveProxy(GuildClubProxy.NAME) as GuildClubProxy;
               _loc2_.guildDefendRankData.mydamage = int(param1.getBody());
               this._view.lblValue.text = String(param1.getBody());
               break;
            case NoticeConst.SC_GUILD_DEFEND_PUSH_RANK:
               this.updateList(param1.getBody(),false);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.SC_GUILD_DEFEND_RANK,NoticeConst.SC_GUILD_DEFEND_MY_RANK,NoticeConst.SC_GUILD_DEFEND_PUSH_RANK];
      }
   }
}

