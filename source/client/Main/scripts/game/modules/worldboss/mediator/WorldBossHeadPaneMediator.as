package game.modules.worldboss.mediator
{
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import game.data.*;
   import game.data.group.HeroDataUtil;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.town.MapId;
   import game.modules.worldboss.data.BossInfo;
   import game.modules.worldboss.view.WorldBossHeadPane;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.VIPPopWindow;
   import mmo.ui.event.ButtonEvent;
   import mmo.utils.Guid;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.NumberOfImageGenerater;
   
   public class WorldBossHeadPaneMediator extends PirateMediator
   {
      
      public static const NAME:String = "WorldBossHeadPaneMediator";
      
      private var hp:int;
      
      public function WorldBossHeadPaneMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this.getView().addEventListener(ModuleEvent.modulePart_Show,this.showHandler);
         this.getView().chkAuto.addEventListener(ButtonEvent.Button_Update,this.chkAutoChange);
      }
      
      private function chkAutoChange(param1:Event) : void
      {
         var vipAutoLevel:int = 0;
         var event:Event = param1;
         vipAutoLevel = int(XmlManager.vipConfing.vip.(@level == MainData.getInstance().userData.vip)[0].@vipAutoLevel);
         if(!vipAutoLevel)
         {
            PopUpCenter.addPopUp(Guid.getUID(),new VIPPopWindow(Globalization.getString("Gl.127")),true,true);
            this.getView().chkAuto.removeEventListener(ButtonEvent.Button_Update,this.chkAutoChange);
            this.getView().chkAuto.isCheck = false;
            this.getView().chkAuto.addEventListener(ButtonEvent.Button_Update,this.chkAutoChange);
            return;
         }
         MapId.isAutoAttackBoss = this.getView().chkAuto.isCheck;
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      private function updatePos() : void
      {
         this.getView().x = Core.stgW - this.getView().width >> 1;
         this.getView().y = 50;
      }
      
      private function showHandler(param1:ModuleEvent) : void
      {
         var data:BossInfo;
         var bossXml:XML;
         var arr1:Array;
         var arr2:Array;
         var iconId:uint;
         var i:int;
         var event:ModuleEvent = param1;
         this.updatePos();
         data = BossInfo.ins();
         bossXml = BossInfo.getBossXml(data.bossId);
         arr1 = Boolean(bossXml.@levelArr) && bossXml.@levelArr.toString() != "" ? bossXml.@levelArr.toString().split("|") : [];
         arr2 = Boolean(bossXml.@levelIconArr) && bossXml.@levelIconArr.toString() != "" ? bossXml.@levelIconArr.toString().split("|") : [];
         iconId = uint(int(BossInfo.getBossXml(data.bossId).@icon));
         i = int(arr1.length);
         while(i > 0)
         {
            if(data.level >= int(arr1[i - 1]))
            {
               iconId = uint(int(arr2[i - 1]));
               break;
            }
            i--;
         }
         this.getView().bossPro.updateProgressByVal(data.hp,data.max_hp);
         this.getView().bossPro.labelText = data.hp + "/" + data.max_hp;
         this.getView().lbllevel.text = "Lv." + data.level;
         this.getView().lblname.text = data.bossName;
         this.getView().headerBmp.setUrl(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(iconId)));
         this.getView().chkAuto.removeEventListener(ButtonEvent.Button_Update,this.chkAutoChange);
         this.getView().chkAuto.isCheck = MapId.isAutoAttackBoss;
         this.getView().chkAuto.addEventListener(ButtonEvent.Button_Update,this.chkAutoChange);
         this.hp = data.hp;
         this.getView().chkAuto.visible = false;
         super.checkDataAvialable(function():void
         {
            updateAutoShow();
         });
      }
      
      private function updateAutoShow() : void
      {
         this.getView().chkAuto.visible = MainData.getInstance().userData.vip > 0;
      }
      
      private function showHpAni() : void
      {
         var v:int;
         var bmpdata:BitmapData;
         var startx:int;
         var starty:int;
         var endy:int;
         var lbl:Bitmap = null;
         var complete:Function = null;
         complete = function():void
         {
            if(lbl.parent)
            {
               lbl.bitmapData = null;
               lbl.parent.removeChild(lbl);
            }
         };
         this.getView().bossPro.updateProgressByVal(BossInfo.ins().hp,BossInfo.ins().max_hp,true);
         this.getView().bossPro.labelText = BossInfo.ins().hp + "/" + BossInfo.ins().max_hp;
         v = BossInfo.ins().hp - this.hp;
         this.hp = BossInfo.ins().hp;
         if(v > 0)
         {
            return;
         }
         bmpdata = NumberOfImageGenerater.generate(v,NumberOfImageGenerater.TYPE_LAN,0,true);
         lbl = new Bitmap(bmpdata);
         this.getView().addChild(lbl);
         startx = 164;
         starty = 33;
         endy = starty - 60;
         lbl.x = startx;
         lbl.y = starty;
         TweenLite.to(lbl,1,{
            "y":endy,
            "onComplete":complete
         });
      }
      
      public function getView() : WorldBossHeadPane
      {
         return this.getViewComponent() as WorldBossHeadPane;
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
            case NoticeConst.SC_BOSS_CHANGEHP:
               this.showHpAni();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.SC_BOSS_CHANGEHP];
      }
   }
}

