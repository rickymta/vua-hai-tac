package game.modules.guildClub.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.*;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DonateWindow extends PopUpWindow
   {
      
      public var btnOk:Button;
      
      public var btnNo:Button;
      
      private var listArr:Array;
      
      private var selectData:Array;
      
      public function DonateWindow()
      {
         super();
         this.title = Globalization.getString("Globalization.351");
         this.btnOk = new Button(Globalization.queding,null,80);
         addToPane(this.btnOk);
         this.btnNo = new Button(Globalization.quxiao,null,80);
         addToPane(this.btnNo);
         this.listArr = [];
         this.isLive = false;
         AppFacade.instance.registerMediator(new DonateWindowMediator(null,this));
      }
      
      private function clear() : void
      {
         var _loc1_:UISprite = null;
         for each(_loc1_ in this.listArr)
         {
            _loc1_.dispose();
         }
         this.listArr.length = 0;
      }
      
      override public function show(param1:Object) : void
      {
         var oy:int = 0;
         var ox:int = 0;
         var i:int = 0;
         var xml:XML = null;
         var parr:Array = null;
         var list:String = null;
         var bg:UISkin = null;
         var arr:Array = null;
         var item:DonateItem = null;
         var data:Object = param1;
         this.clear();
         oy = 10;
         ox = 20;
         i = 0;
         xml = XmlManager.vipConfing.vip.(@level == MainData.getInstance().userData.vip)[0];
         parr = String(xml.@maxContributeAndPrestige).split(",");
         for each(list in parr)
         {
            arr = String(list).split("|");
            item = new DonateItem();
            item.setData(arr);
            addToPane(item);
            this.listArr.push(item);
            item.y += oy;
            item.x = ox;
            oy += 60;
            item.addEventListener(ButtonEvent.Button_turnOn,this.clickRadio);
            if(i == 0)
            {
               item.select();
            }
            i++;
         }
         bg = UIManager.getUISkin("group_bg");
         bg.x = 10;
         bg.y = 35;
         bg.width = 280;
         bg.height = oy + 10;
         this.addChildAt(bg,1);
         this.btnOk.x = 40;
         this.btnNo.x = this.btnOk.x + 130;
         this.btnNo.y = this.btnOk.y = oy + 20;
         setSize(303,oy + 100);
         this.btnNo.addEventListener(MouseEvent.CLICK,function():void
         {
            close();
         });
         this.btnOk.addEventListener(MouseEvent.CLICK,this.clickOk);
      }
      
      private function clickOk(param1:Event) : void
      {
         var _loc6_:String = null;
         var _loc2_:Array = this.selectData;
         if(MainData.getInstance().userData.gold_num < int(_loc2_[0]))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.352")});
            return;
         }
         var _loc3_:int = int(_loc2_[1]);
         var _loc4_:int = MainData.getInstance().groupData.roleModle.level * (25 + _loc2_[0] / 5);
         var _loc5_:String = MainData.getInstance().guildData.name ? MainData.getInstance().guildData.name : "";
         if(int(_loc2_[0] / 20) == 0)
         {
            _loc6_ = StringUtil.substitute(Globalization.getString("Globalization.398"),_loc5_,_loc3_,_loc4_);
         }
         else
         {
            _loc6_ = StringUtil.substitute(Globalization.getString("Globalization.353"),_loc5_,int(_loc2_[0] / 20),_loc3_,_loc4_);
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_CONTRIBUTEGOLD,[int(_loc2_[0]),_loc6_]);
         this.close();
      }
      
      private function clickRadio(param1:Event) : void
      {
         var _loc2_:DonateItem = param1.currentTarget as DonateItem;
         this.selectData = _loc2_.getData() as Array;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(DonateWindowMediator.NAME);
         super.dispose();
      }
   }
}

