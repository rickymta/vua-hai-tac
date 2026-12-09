package game.modules.worldboss.view.com
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import game.modules.worldboss.data.BossInfo;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class ItemName extends UISprite
   {
      
      private var _data:Object;
      
      private var lbl1:Label;
      
      private var lblName:Label;
      
      private var lbl2:Label;
      
      private var lblValue:Label;
      
      public function ItemName()
      {
         super();
         this.buttonMode = true;
         this.mouseChildren = false;
         var _loc1_:Bitmap = new Bitmap(new BitmapData(1,1,true,0));
         _loc1_.width = 210;
         _loc1_.height = 17;
         addChild(_loc1_);
         this.lbl1 = new Label("",new TextFormat("Verdana",12,16711680,null,null,false));
         addChild(this.lbl1);
         this.lbl1.x = 15;
         this.lblName = new Label("",new TextFormat("Verdana",12,16711680,null,null,true));
         addChild(this.lblName);
         this.lblName.x = 40;
         this.lblValue = new Label("",new TextFormat("Verdana",12,16711680,null,null,false));
         addChild(this.lblValue);
         this.lblValue.x = 133;
         this.addEventListener(MouseEvent.CLICK,this.mouseClick);
      }
      
      private function mouseClick(param1:Event) : void
      {
         if(!this._data.hasOwnProperty("uid"))
         {
            return;
         }
         if(this._data.uid == MainData.getInstance().userData.uid)
         {
            return;
         }
         UserBaseInfoGroup.instance.addUserBaseInfo(this._data.uid,this._data.uname);
         var _loc2_:Point = this.localToGlobal(new Point(this.mouseX,this.mouseY));
         MenuInfo.show(_loc2_.x,_loc2_.y,this._data.uid,[MenuInfo.SHOWINFO,MenuInfo.ADDFRIEND,MenuInfo.CHAT_PRIVATE,MenuInfo.SHIELD]);
      }
      
      private function set textColor(param1:uint) : void
      {
         this.lblValue.textColor = this.lbl1.textColor = this.lblName.textColor = param1;
      }
      
      public function setdata(param1:Object, param2:int) : void
      {
         switch(param2)
         {
            case 0:
               this.textColor = 16711680;
               break;
            case 1:
               this.textColor = 43263;
               break;
            case 2:
               this.textColor = 16759090;
               break;
            default:
               this.textColor = 16777215;
         }
         this._data = param1;
         this.lbl1.text = (param2 + 1).toString() + ".";
         this.lblName.text = param1.uname;
         var _loc3_:String = BossInfo.ins().getproportion(param1.attack_hp);
         this.lblValue.text = param1.attack_hp + " (" + _loc3_ + "%)";
      }
      
      public function setGuildDefendRank(param1:Object, param2:int) : void
      {
         switch(param2)
         {
            case 0:
               this.textColor = 16711680;
               break;
            case 1:
               this.textColor = 43263;
               break;
            case 2:
               this.textColor = 16759090;
               break;
            default:
               this.textColor = 16777215;
         }
         this._data = param1;
         this.lbl1.text = (param2 + 1).toString() + ".";
         if(param1.hasOwnProperty("uname"))
         {
            this.lblName.text = param1.uname;
         }
         else
         {
            this.lblName.text = param1.guildname;
         }
         this.lblValue.text = param1.damage;
      }
   }
}

